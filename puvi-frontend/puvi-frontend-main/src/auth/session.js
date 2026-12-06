// File Path: puvi-frontend/puvi-frontend-main/src/auth/session.js
// Sign-in plumbing (session 6, 06-12-2026).
// Every request to the PUVI backend carries the signed-in person's Supabase
// token. Screens call fetch() in many places, so fetch itself is wrapped once
// here: requests to the backend get an Authorization header, nothing else is
// touched. A 401 from the backend tells the sign-in gate to ask again.
import { createClient } from '@supabase/supabase-js';

export const API_BASE = process.env.REACT_APP_API_URL || 'https://puvi-backend.onrender.com';

const originalFetch = window.fetch.bind(window);
let supabase = null;

export const getSupabase = () => supabase;

export const initSupabase = (url, anonKey) => {
  if (!supabase) {
    supabase = createClient(url, anonKey, {
      auth: { persistSession: true, autoRefreshToken: true, detectSessionInUrl: true, flowType: 'pkce' }
    });
  }
  return supabase;
};

export const getToken = async () => {
  if (!supabase) return null;
  const { data } = await supabase.auth.getSession();
  return data && data.session ? data.session.access_token : null;
};

const isBackend = (input) => {
  const url = typeof input === 'string' ? input : (input && input.url) || '';
  return url.startsWith(API_BASE);
};

window.fetch = async (input, init = {}) => {
  if (!isBackend(input)) return originalFetch(input, init);
  const token = await getToken();
  const headers = new Headers(init.headers || (typeof input !== 'string' && input.headers) || {});
  if (token && !headers.has('Authorization')) headers.set('Authorization', `Bearer ${token}`);
  const response = await originalFetch(input, { ...init, headers });
  const url = typeof input === 'string' ? input : input.url;
  if (response.status === 401 && !url.includes('/api/auth/')) {
    window.dispatchEvent(new CustomEvent('puvi-auth-expired'));
  }
  return response;
};

// The backend's own settings: is sign-in required, and which Supabase project
export const loadAuthConfig = async () => {
  const r = await originalFetch(`${API_BASE}/api/auth/config`);
  const body = await r.json();
  return body.data;
};

export const fetchMe = async () => {
  const r = await window.fetch(`${API_BASE}/api/auth/me`);
  const body = await r.json().catch(() => ({}));
  return { status: r.status, user: body.data || null, error: body.error };
};
