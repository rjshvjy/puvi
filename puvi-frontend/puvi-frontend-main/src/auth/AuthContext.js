// File Path: puvi-frontend/puvi-frontend-main/src/auth/AuthContext.js
import { createContext, useContext } from 'react';

// { user: {email, name, role} | null, authRequired: bool, signOut: fn }
export const AuthContext = createContext({ user: null, authRequired: false, signOut: () => {}, signIn: () => {} });
export const useAuth = () => useContext(AuthContext);

export const ROLE_LABELS = {
  admin: 'Admin', accountant: 'Accountant', operator: 'Operator', viewer: 'Viewer'
};
