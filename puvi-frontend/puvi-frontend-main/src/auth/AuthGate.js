// File Path: puvi-frontend/puvi-frontend-main/src/auth/AuthGate.js
// Shows the Google sign-in page until the person is signed in and on the
// PUVI user list; then shows the app. When the backend says sign-in is not
// required yet, the app opens as before.
import React, { useCallback, useEffect, useState } from 'react';
import { AuthContext } from './AuthContext';
import { fetchMe, getSupabase, initSupabase, loadAuthConfig } from './session';
import './AuthGate.css';

function GoogleMark() {
  return (
    <svg width="18" height="18" viewBox="0 0 24 24" aria-hidden="true">
      <path fill="#4285F4" d="M23.52 12.27c0-.85-.08-1.67-.22-2.45H12v4.64h6.47c-.28 1.5-1.13 2.78-2.4 3.63v3.02h3.89c2.27-2.09 3.58-5.17 3.58-8.84z" />
      <path fill="#34A853" d="M12 24c3.24 0 5.96-1.07 7.95-2.9l-3.89-3.02c-1.08.72-2.46 1.15-4.06 1.15-3.13 0-5.78-2.11-6.73-4.95H1.26v3.11C3.24 21.3 7.29 24 12 24z" />
      <path fill="#FBBC05" d="M5.27 14.28A7.2 7.2 0 0 1 4.9 12c0-.79.14-1.56.37-2.28V6.61H1.26A11.98 11.98 0 0 0 0 12c0 1.93.46 3.76 1.26 5.39l4.01-3.11z" />
      <path fill="#EA4335" d="M12 4.77c1.76 0 3.35.61 4.6 1.8l3.45-3.45C17.95 1.19 15.24 0 12 0 7.29 0 3.24 2.7 1.26 6.61l4.01 3.11C6.22 6.88 8.87 4.77 12 4.77z" />
    </svg>
  );
}

export default function AuthGate({ children }) {
  const [state, setState] = useState({ phase: 'loading', user: null, authRequired: false, error: null });

  const check = useCallback(async () => {
    try {
      const cfg = await loadAuthConfig();
      if (cfg.supabase_url && cfg.supabase_anon_key) initSupabase(cfg.supabase_url, cfg.supabase_anon_key);
      const supabase = getSupabase();
      const { data } = supabase ? await supabase.auth.getSession() : { data: {} };
      if (!data || !data.session) {
        setState({ phase: cfg.auth_required ? 'signin' : 'open', user: null,
                   authRequired: cfg.auth_required, error: null });
        return;
      }
      const me = await fetchMe();
      if (me.user) {
        setState({ phase: 'open', user: me.user, authRequired: cfg.auth_required, error: null });
      } else if (cfg.auth_required) {
        setState({ phase: 'refused', user: null, authRequired: true,
                   error: me.error || 'This Google account is not allowed into PUVI.' });
      } else {
        setState({ phase: 'open', user: null, authRequired: false, error: null });
      }
    } catch (e) {
      setState({ phase: 'error', user: null, authRequired: false,
                 error: 'Could not reach the PUVI server. It may be starting up; try again in a minute.' });
    }
  }, []);

  const phaseRef = React.useRef('loading');
  phaseRef.current = state.phase;

  useEffect(() => {
    check();
    // Only an open app re-checks; the sign-in page is already asking
    const onExpired = () => { if (getSupabase() && phaseRef.current === 'open') check(); };
    window.addEventListener('puvi-auth-expired', onExpired);
    return () => window.removeEventListener('puvi-auth-expired', onExpired);
  }, [check]);

  useEffect(() => {
    const supabase = getSupabase();
    if (!supabase) return undefined;
    const { data } = supabase.auth.onAuthStateChange((event) => {
      if (event === 'SIGNED_IN' || event === 'SIGNED_OUT') check();
    });
    return () => data.subscription.unsubscribe();
  }, [check, state.phase]);

  const signIn = async () => {
    const supabase = getSupabase();
    if (!supabase) return;
    const { error } = await supabase.auth.signInWithOAuth({
      provider: 'google', options: { redirectTo: window.location.origin }
    });
    if (error) setState((s) => ({ ...s, error: error.message }));
  };

  const signOut = async () => {
    const supabase = getSupabase();
    if (supabase) await supabase.auth.signOut();
    check();
  };

  if (state.phase === 'open') {
    return (
      <AuthContext.Provider value={{ user: state.user, authRequired: state.authRequired, signOut, signIn }}>
        {children}
      </AuthContext.Provider>
    );
  }

  return (
    <div className="auth-page">
      <div className="auth-card">
        <div className="auth-logo">🏭</div>
        <h1>PUVI Oil Manufacturing</h1>
        {state.phase === 'loading' && <p className="auth-muted">Checking your sign-in…</p>}
        {state.phase === 'signin' && (
          <>
            <p className="auth-muted">Sign in with the Google account your admin added.</p>
            <button className="auth-google" onClick={signIn}><GoogleMark /> Sign in with Google</button>
          </>
        )}
        {state.phase === 'refused' && (
          <>
            <p className="auth-error">{state.error}</p>
            <button className="auth-secondary" onClick={signOut}>Use a different Google account</button>
          </>
        )}
        {state.phase === 'error' && (
          <>
            <p className="auth-error">{state.error}</p>
            <button className="auth-secondary" onClick={check}>Try again</button>
          </>
        )}
        {state.error && state.phase === 'signin' && <p className="auth-error">{state.error}</p>}
      </div>
    </div>
  );
}
