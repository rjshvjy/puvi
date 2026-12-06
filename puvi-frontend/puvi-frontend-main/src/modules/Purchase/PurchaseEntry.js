// Purchase entry page: one purchase, its history, and the Edit / Correct /
// Reverse / Cancel actions the correction rules allow right now.
// Opened by clicking a purchase in Purchase History (drill-down).
import React, { useCallback, useEffect, useState } from 'react';
import './PurchaseEntry.css';
import { useAuth } from '../../auth/AuthContext';

const API = 'https://puvi-backend.onrender.com';
const USER_KEY = 'puvi_correction_user';

const money = (v) => `₹${Number(v || 0).toFixed(2)}`;
const qty = (v) => Number(v || 0).toLocaleString('en-IN', { maximumFractionDigits: 3 });

const STATUS_LABEL = {
  active: 'Active',
  reversed: 'Reversed',
  cancelled: 'Cancelled',
  superseded: 'Superseded',
};

// Which reasons fit which action
const CATEGORY_FOR = {
  edit: ['QUICK_EDIT', 'AMOUNT_TYPO', 'QTY_AMEND', 'WRONG_DATE', 'PAPER_WRONG'],
  correct: ['AMOUNT_TYPO', 'QTY_AMEND', 'WRONG_DATE', 'PAPER_WRONG', 'POST_LOCK'],
  reverse: ['AMOUNT_TYPO', 'QTY_AMEND', 'WRONG_ITEM', 'WRONG_PARTY', 'WRONG_DATE', 'PAPER_WRONG', 'POST_LOCK'],
  cancel: ['DUPLICATE', 'FICTITIOUS'],
};

const ACTION_TITLE = {
  edit: 'Edit purchase',
  correct: 'Correct purchase',
  reverse: 'Reverse purchase',
  cancel: 'Cancel purchase',
};

const ACTION_HELP = {
  edit: 'Change the figures below. The system keeps the original and posts the change as a reversal plus a new entry.',
  correct: 'The original is reversed and the corrected purchase below is posted in its place.',
  reverse: 'The purchase is reversed and its stock taken back out. Nothing replaces it; enter the right purchase separately if needed (for example, wrong supplier or material).',
  cancel: 'Only for a duplicate entry or a purchase that never happened. The entry is kept, marked cancelled, and its stock taken back out.',
};

function draftFrom(entry) {
  const p = entry.purchase;
  return {
    invoice_ref: p.invoice_ref || '',
    purchase_date: p.purchase_date || '',
    transport_cost: Number(p.transport_cost || 0),
    handling_charges: Number(p.loading_charges || 0),
    items: entry.items
      .filter((i) => i.record_status === 'active')
      .map((i) => ({
        material_id: i.material_id,
        material_name: i.material_name,
        unit: i.unit,
        quantity: Number(i.quantity),
        rate: Number(i.rate),
        gst_rate: Number(i.gst_rate),
        transport_charges: Number(i.transport_charges || 0),
        handling_charges: Number(i.handling_charges || 0),
      })),
  };
}

const PurchaseEntry = ({ purchaseId, onBack, onOpen, initialNotice }) => {
  const [entry, setEntry] = useState(null);
  const [error, setError] = useState('');
  const [notice, setNotice] = useState(initialNotice || '');
  const [action, setAction] = useState(null);
  const [draft, setDraft] = useState(null);
  const [category, setCategory] = useState('');
  const [reason, setReason] = useState('');
  // Signed in: the server knows who you are and what your role allows.
  // Not signed in (sign-in switched off): type a name, tick admin, as before.
  const { user: signedIn } = useAuth();
  const [user, setUser] = useState(() => localStorage.getItem(USER_KEY) || '');
  const [asAdmin, setAsAdmin] = useState(false);
  const [busy, setBusy] = useState(false);
  const [blockers, setBlockers] = useState(null);

  const load = useCallback(async (admin = asAdmin) => {
    setError('');
    try {
      const res = await fetch(`${API}/api/purchases/${purchaseId}/entry${admin ? '?admin=1' : ''}`);
      const body = await res.json();
      if (!body.success) throw new Error(body.error || 'Could not load the purchase');
      setEntry(body.data);
    } catch (e) {
      setError(e.message);
    }
  }, [purchaseId, asAdmin]);

  useEffect(() => { load(); }, [load]);

  const startAction = (name) => {
    setAction(name);
    setDraft(name === 'edit' || name === 'correct' ? draftFrom(entry) : null);
    setCategory(CATEGORY_FOR[name][0]);
    setReason('');
    setBlockers(null);
    setNotice('');
    setError('');
  };

  const setItem = (index, field, value) => {
    setDraft((d) => ({
      ...d,
      items: d.items.map((it, i) => (i === index ? { ...it, [field]: value } : it)),
    }));
  };

  const submit = async () => {
    if (!reason.trim()) { setError('Please write a reason for the correction.'); return; }
    if (!signedIn && !user.trim()) { setError('Please enter your name.'); return; }
    if (!signedIn) localStorage.setItem(USER_KEY, user.trim());
    const p = entry.purchase;
    const payload = {
      action: action === 'correct' ? 'reverse' : action,
      category,
      reason: reason.trim(),
      user: user.trim(),
      is_admin: asAdmin,
    };
    if (draft) {
      payload.replacement = {
        supplier_id: p.supplier_id,
        invoice_ref: draft.invoice_ref,
        purchase_date: draft.purchase_date,
        transport_cost: draft.transport_cost,
        handling_charges: draft.handling_charges,
        items: draft.items.map(({ material_name, unit, ...rest }) => rest),
      };
    }
    setBusy(true);
    setError('');
    setBlockers(null);
    try {
      const res = await fetch(`${API}/api/purchases/${purchaseId}/correct`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(payload),
      });
      const body = await res.json();
      if (!body.success) {
        setError(body.error || 'The correction was refused');
        if (body.dependants) setBlockers(body);
        return;
      }
      const costs = (body.data.cost_corrections || []).map((c) => (c.treatment === 'recomputed'
        ? `batch ${c.batch_code} cost recomputed by ${money(c.amount)}`
        : `${money(c.amount)} posted to cost corrections for ${c.period}`));
      const done = [body.message, ...costs].join('. ');
      setNotice(done);
      setAction(null);
      if (body.data.new_id && onOpen) {
        onOpen(body.data.new_id, `${done}. This is the corrected entry.`);
      } else {
        load();
      }
    } catch (e) {
      setError(e.message);
    } finally {
      setBusy(false);
    }
  };

  if (error && !entry) {
    return (
      <div className="pe-page">
        <button className="btn-secondary" onClick={onBack}>← Back to history</button>
        <div className="pe-alert pe-alert-error">{error}</div>
      </div>
    );
  }
  if (!entry) return <div className="pe-page">Loading purchase…</div>;

  const p = entry.purchase;
  const policy = entry.policy;
  const live = p.record_status === 'active';
  const items = live ? entry.items.filter((i) => i.record_status === 'active') : entry.items;
  const categories = entry.categories.filter((c) => action && CATEGORY_FOR[action].includes(c.code));

  return (
    <div className="pe-page">
      <div className="pe-topbar">
        <button className="btn-secondary" onClick={onBack}>← Back to history</button>
        <span className={`pe-status pe-status-${p.record_status}`}>{STATUS_LABEL[p.record_status] || p.record_status}</span>
      </div>

      <div className="form-card">
        <h3 className="section-title">Purchase {p.invoice_ref}</h3>
        <div className="pe-facts">
          <div><span>Date</span>{p.purchase_date}</div>
          <div><span>Supplier</span>{p.supplier_name}</div>
          <div><span>Traceable code</span>{p.traceable_code || '-'}</div>
          <div><span>Subtotal</span>{money(p.subtotal)}</div>
          <div><span>GST</span>{money(p.total_gst_amount)}</div>
          <div><span>Transport / handling</span>{money(p.transport_cost)} / {money(p.loading_charges)}</div>
          <div><span>Total</span><strong>{money(p.total_cost)}</strong></div>
        </div>
        {p.replaces && (
          <p className="pe-link">Corrects purchase <button className="pe-linkbtn" onClick={() => onOpen(p.replaces)}>#{p.replaces}</button></p>
        )}
        {p.reversed_by && (
          <p className="pe-link">Reversed by entry #{p.reversed_by}</p>
        )}

        <table className="history-table pe-items">
          <thead>
            <tr><th>Material</th><th>Qty</th><th>Rate</th><th>GST %</th><th>Charges</th><th>Total</th><th>Landed / unit</th><th>Now in stock</th></tr>
          </thead>
          <tbody>
            {items.map((i) => (
              <tr key={i.item_id}>
                <td>{i.material_name}</td>
                <td>{qty(i.quantity)} {i.unit}</td>
                <td>{money(i.rate)}</td>
                <td>{Number(i.gst_rate)}</td>
                <td>{money(Number(i.transport_charges || 0) + Number(i.handling_charges || 0))}</td>
                <td>{money(i.total_amount)}</td>
                <td>{money(i.landed_cost_per_unit)}</td>
                <td>{entry.stock[i.material_id] ? qty(entry.stock[i.material_id].on_hand) : '-'}</td>
              </tr>
            ))}
          </tbody>
        </table>
      </div>

      {notice && <div className="pe-alert pe-alert-ok">{notice}</div>}

      {live && !action && (
        <div className="form-card">
          <h3 className="section-title">Corrections</h3>
          {policy.warning && <div className="pe-alert pe-alert-warn">{policy.warning}</div>}
          {policy.needs_admin && !signedIn && (
            <label className="pe-admin">
              <input type="checkbox" checked={asAdmin} onChange={(e) => { setAsAdmin(e.target.checked); load(e.target.checked); }} />
              I am acting as admin
            </label>
          )}
          {policy.blocked ? (
            <div className="pe-alert pe-alert-error">{policy.blocked}</div>
          ) : (
            <div className="pe-actions">
              {policy.edit && <button className="btn-primary" onClick={() => startAction('edit')}>Edit</button>}
              {!policy.edit && policy.reverse && <button className="btn-primary" onClick={() => startAction('correct')}>Correct</button>}
              {policy.reverse && <button className="btn-secondary" onClick={() => startAction('reverse')}>Reverse</button>}
              {policy.cancel && <button className="btn-danger" onClick={() => startAction('cancel')}>Cancel</button>}
            </div>
          )}
          {policy.edit && <p className="pe-hint">You can edit this purchase for 24 hours after it was entered. After that, use Correct.</p>}
          {entry.dependants.length > 0 && (
            <div className="pe-deps">
              <strong>Batches that may have used this stock</strong>
              <ul>
                {entry.dependants.map((b) => (
                  <li key={b.batch_id}>{b.batch_code} ({b.production_date}), {qty(b.seed_quantity)} kg seed{b.oil_used ? ', oil already blended or packed' : ''}</li>
                ))}
              </ul>
            </div>
          )}
        </div>
      )}

      {action && (
        <div className="form-card">
          <h3 className="section-title">{ACTION_TITLE[action]}</h3>
          <p className="pe-hint">{ACTION_HELP[action]}</p>

          {draft && (
            <>
              <div className="pe-form-row">
                <label>Invoice<input value={draft.invoice_ref} onChange={(e) => setDraft({ ...draft, invoice_ref: e.target.value })} /></label>
                <label>Date (DD-MM-YYYY)<input value={draft.purchase_date} onChange={(e) => setDraft({ ...draft, purchase_date: e.target.value })} /></label>
                <label>Transport<input type="number" step="0.01" value={draft.transport_cost} onChange={(e) => setDraft({ ...draft, transport_cost: e.target.value })} /></label>
                <label>Handling<input type="number" step="0.01" value={draft.handling_charges} onChange={(e) => setDraft({ ...draft, handling_charges: e.target.value })} /></label>
              </div>
              <table className="history-table pe-items">
                <thead>
                  <tr><th>Material</th><th>Qty</th><th>Rate</th><th>GST %</th><th>Transport</th><th>Handling</th></tr>
                </thead>
                <tbody>
                  {draft.items.map((it, idx) => (
                    <tr key={idx}>
                      <td>{it.material_name}</td>
                      {['quantity', 'rate', 'gst_rate', 'transport_charges', 'handling_charges'].map((f) => (
                        <td key={f}><input type="number" step="0.01" value={it[f]} onChange={(e) => setItem(idx, f, e.target.value)} /></td>
                      ))}
                    </tr>
                  ))}
                </tbody>
              </table>
              <p className="pe-hint">Wrong supplier or material? Use Reverse, then enter the right purchase.</p>
            </>
          )}

          <div className="pe-form-row">
            <label>Reason type
              <select value={category} onChange={(e) => setCategory(e.target.value)}>
                {categories.map((c) => <option key={c.code} value={c.code}>{c.label}</option>)}
              </select>
            </label>
            {signedIn
              ? <label>Recorded as<input value={signedIn.name} readOnly /></label>
              : <label>Your name<input value={user} onChange={(e) => setUser(e.target.value)} /></label>}
          </div>
          <label className="pe-reason">Reason (required)
            <textarea rows={2} value={reason} onChange={(e) => setReason(e.target.value)} placeholder="What was wrong, and what the paper says" />
          </label>

          {error && <div className="pe-alert pe-alert-error">{error}</div>}
          {blockers && blockers.dependants && blockers.dependants.length > 0 && (
            <div className="pe-deps">
              <strong>Reverse these first (newest first), or record the difference as a stock adjustment:</strong>
              <ul>
                {blockers.dependants.map((b) => <li key={b.batch_id}>{b.batch_code} ({b.production_date})</li>)}
              </ul>
            </div>
          )}

          <div className="pe-actions">
            <button className={action === 'cancel' ? 'btn-danger' : 'btn-primary'} disabled={busy} onClick={submit}>
              {busy ? 'Saving…' : `Confirm ${action === 'correct' ? 'correction' : action}`}
            </button>
            <button className="btn-secondary" disabled={busy} onClick={() => setAction(null)}>Back</button>
          </div>
        </div>
      )}

      {entry.history.length > 0 && (
        <div className="form-card">
          <h3 className="section-title">History</h3>
          <ul className="pe-history">
            {entry.history.map((h) => (
              <li key={h.audit_id}>
                <strong>{h.action}</strong> by {h.changed_by || 'unknown'} on {new Date(h.changed_at).toLocaleString('en-IN')}
                {h.category ? ` · ${h.category}` : ''}{h.reason ? ` · ${h.reason}` : ''}
                {h.related_record_id && h.action !== 'CANCEL' && (
                  <> · <button className="pe-linkbtn" onClick={() => onOpen(h.related_record_id)}>entry #{h.related_record_id}</button></>
                )}
              </li>
            ))}
          </ul>
        </div>
      )}
    </div>
  );
};

export default PurchaseEntry;
