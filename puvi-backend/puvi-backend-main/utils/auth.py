"""
Sign-in and roles (session 6, 06-12-2026), modelled on the farm app.

People sign in with Google through Supabase Auth in the browser. Every API
request then carries the Supabase access token (Authorization: Bearer ...).
This module checks the token by asking Supabase who it belongs to (no secret
is needed for that, only the project's public anon key), then looks the email
up in app_users. Only people an admin has added, and who are active, get in.

Roles (smallest to largest):
  viewer      reads only
  operator    makes entries; edits own entries within 24 hours
  accountant  everything an operator does, plus Reverse and Cancel
  admin       everything, including GST-filed months and the user list

PUVI_AUTH switches it on: 'on' requires sign-in on every /api request;
anything else (the default until Google sign-in is configured) leaves the API
open as before, but still records who did what when a token is sent.
"""
import json
import os
import time
import urllib.error
import urllib.request

from flask import g, jsonify, request
from flask.wrappers import Request

SUPABASE_URL = os.environ.get('SUPABASE_URL', 'https://jkhyjizbfxhmhopqweat.supabase.co')
# Public key, the same one the browser uses
SUPABASE_ANON_KEY = os.environ.get(
    'SUPABASE_ANON_KEY',
    'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImpraHlqaXpiZnhobWhvcHF3ZWF0Iiwicm9sZSI6'
    'ImFub24iLCJpYXQiOjE3NTQxMzgzMTEsImV4cCI6MjA2OTcxNDMxMX0.d3167i-rqkytGVS2qOva6KlrFGeAlgZU_XY3JtBq_2w')

ROLES = ('viewer', 'operator', 'accountant', 'admin')
RANK = {r: i for i, r in enumerate(ROLES)}

# Requests anyone may make, signed in or not
PUBLIC_PATHS = {'/', '/api/health', '/api/test-cors', '/api/auth/config'}

_token_cache = {}          # token -> (email, cached_until)
CACHE_SECONDS = 300


def auth_required():
    return os.environ.get('PUVI_AUTH', 'off').lower() == 'on'


def _email_for_token(token):
    """Ask Supabase whose token this is. Returns the email, or None."""
    hit = _token_cache.get(token)
    now = time.time()
    if hit and hit[1] > now:
        return hit[0]
    req = urllib.request.Request(f"{SUPABASE_URL}/auth/v1/user", headers={
        'Authorization': f'Bearer {token}', 'apikey': SUPABASE_ANON_KEY})
    try:
        with urllib.request.urlopen(req, timeout=10) as resp:
            email = (json.loads(resp.read().decode()).get('email') or '').lower() or None
    except (urllib.error.URLError, ValueError, TimeoutError):
        return None
    if email:
        if len(_token_cache) > 500:
            _token_cache.clear()
        _token_cache[token] = (email, now + CACHE_SECONDS)
    return email


# Tests replace this to sign in without Supabase
email_for_token = _email_for_token


def load_user(cur, email):
    cur.execute("""SELECT user_id, email, full_name, role, is_active
                   FROM app_users WHERE lower(email) = lower(%s)""", (email,))
    row = cur.fetchone()
    if not row:
        return None
    return {'user_id': row[0], 'email': row[1], 'name': row[2] or row[1],
            'role': row[3], 'is_active': row[4]}


def current_user():
    return getattr(g, 'user', None)


def current_role():
    u = current_user()
    return u['role'] if u else None


def has_role(minimum):
    role = current_role()
    if role is None:
        return not auth_required()
    return RANK[role] >= RANK[minimum]


def _deny(status, message):
    resp = jsonify({'success': False, 'error': message, 'auth': True})
    resp.status_code = status
    return resp


def check_request(get_db_connection, close_connection):
    """before_request hook: who is calling, and may they?"""
    g.user = None
    if request.method == 'OPTIONS' or request.path in PUBLIC_PATHS:
        return None
    if not request.path.startswith('/api/'):
        return None

    header = request.headers.get('Authorization', '')
    token = header[7:].strip() if header.lower().startswith('bearer ') else None
    if not token:
        return _deny(401, 'Please sign in.') if auth_required() else None

    email = email_for_token(token)
    if not email:
        return _deny(401, 'Your sign-in has expired. Please sign in again.') if auth_required() else None

    conn = get_db_connection()
    cur = conn.cursor()
    try:
        user = load_user(cur, email)
        if user and user['is_active']:
            cur.execute("UPDATE app_users SET last_seen_at = now() WHERE user_id = %s", (user['user_id'],))
            conn.commit()
    finally:
        close_connection(conn, cur)

    if not user or not user['is_active']:
        return _deny(403, f'{email} is not allowed into PUVI. Ask an admin to add you.') \
            if auth_required() else None
    g.user = user

    # Viewers read only
    if user['role'] == 'viewer' and request.method != 'GET':
        return _deny(403, 'Your role can view but not change anything.')
    # The user list is for admins
    if request.path.startswith('/api/users') and user['role'] != 'admin':
        return _deny(403, 'Only an admin can manage users.')
    return None


# Fields that say who did something: always the signed-in person, never what
# the screen sent
WHO_FIELDS = ('created_by', 'entered_by', 'user', 'edited_by', 'approved_by', 'reversed_by_user')


class PuviRequest(Request):
    """A request whose JSON body names the signed-in person as the doer."""

    def get_json(self, *args, **kwargs):
        data = super().get_json(*args, **kwargs)
        user = getattr(g, 'user', None) if g else None
        if user and isinstance(data, dict):
            for field in WHO_FIELDS:
                if field in data or field == 'created_by':
                    data[field] = user['email']
            data['is_admin'] = user['role'] == 'admin'
            data['_role'] = user['role']
        return data
