// File Path: puvi-frontend/puvi-frontend-main/src/modules/Users/index.js
// Who may sign in, and with what role. Admins only.
import React, { useEffect, useState } from 'react';
import { API_BASE } from '../../auth/session';
import { ROLE_LABELS, useAuth } from '../../auth/AuthContext';
import './Users.css';

const ROLE_HELP = {
  admin: 'Everything, including GST-filed months and this user list',
  accountant: 'All entries, plus Reverse and Cancel of anyone\'s entry',
  operator: 'Makes entries; edits own entries within 24 hours',
  viewer: 'Sees everything, changes nothing'
};

const call = async (path, body) => {
  const r = await fetch(`${API_BASE}${path}`, body ? {
    method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify(body)
  } : undefined);
  const data = await r.json().catch(() => ({}));
  if (!r.ok || data.success === false) throw new Error(data.error || `Request failed (${r.status})`);
  return data;
};

const when = (iso) => (iso ? new Date(iso).toLocaleString('en-IN', { dateStyle: 'medium', timeStyle: 'short' }) : 'Never');

export default function Users() {
  const { user } = useAuth();
  const [rows, setRows] = useState([]);
  const [form, setForm] = useState({ email: '', full_name: '', role: 'operator' });
  const [message, setMessage] = useState(null);

  const load = async () => {
    try { setRows((await call('/api/users')).data); } catch (e) { setMessage({ type: 'error', text: e.message }); }
  };
  useEffect(() => { load(); }, []);

  const add = async (e) => {
    e.preventDefault();
    try {
      const r = await call('/api/users', form);
      setMessage({ type: 'success', text: r.message });
      setForm({ email: '', full_name: '', role: 'operator' });
      load();
    } catch (err) { setMessage({ type: 'error', text: err.message }); }
  };

  const change = async (row, patch) => {
    try {
      await call(`/api/users/${row.user_id}`, patch);
      setMessage({ type: 'success', text: `Saved ${row.email}` });
      load();
    } catch (err) { setMessage({ type: 'error', text: err.message }); }
  };

  if (user && user.role !== 'admin') {
    return <div className="users-page"><p>Only an admin can manage users.</p></div>;
  }

  return (
    <div className="users-page">
      {message && <div className={`users-msg ${message.type}`}>{message.text}</div>}

      <form className="users-add" onSubmit={add}>
        <h3>Add a person</h3>
        <div className="users-add-row">
          <input type="email" required placeholder="Gmail address" value={form.email}
                 onChange={(e) => setForm({ ...form, email: e.target.value })} />
          <input placeholder="Name" value={form.full_name}
                 onChange={(e) => setForm({ ...form, full_name: e.target.value })} />
          <select value={form.role} onChange={(e) => setForm({ ...form, role: e.target.value })}>
            {Object.keys(ROLE_LABELS).map((r) => <option key={r} value={r}>{ROLE_LABELS[r]}</option>)}
          </select>
          <button type="submit">Add</button>
        </div>
        <p className="users-help">{ROLE_HELP[form.role]}</p>
      </form>

      <table className="users-table">
        <thead>
          <tr><th>Name</th><th>Email</th><th>Role</th><th>Last signed in</th><th>Can sign in</th></tr>
        </thead>
        <tbody>
          {rows.map((r) => (
            <tr key={r.user_id} className={r.is_active ? '' : 'inactive'}>
              <td>{r.full_name || '—'}</td>
              <td>{r.email}</td>
              <td>
                <select value={r.role} onChange={(e) => change(r, { role: e.target.value })}
                        disabled={user && user.user_id === r.user_id}>
                  {Object.keys(ROLE_LABELS).map((k) => <option key={k} value={k}>{ROLE_LABELS[k]}</option>)}
                </select>
              </td>
              <td>{when(r.last_seen_at)}</td>
              <td>
                <label className="users-switch">
                  <input type="checkbox" checked={r.is_active}
                         disabled={user && user.user_id === r.user_id}
                         onChange={(e) => change(r, { is_active: e.target.checked })} />
                  {r.is_active ? 'Yes' : 'No'}
                </label>
              </td>
            </tr>
          ))}
        </tbody>
      </table>
    </div>
  );
}
