import { storeApiBase } from './config.js';

const LOCALE = /^\/[a-z]{2}(?:-[a-z]{2})?(?=\/|$)/i;

const THANK_YOU = /^\/(?:order-completed\/([^/]+)\/invoice|orders\/([^/]+)\/completed)\/?$/;

export function storeOrigin(storeHost: string): string {
  const host = storeHost.trim().replace(/^https?:\/\//i, '').split('/')[0].toLowerCase();
  if (!host) throw new Error('storeHost is empty');
  return `https://${host}`;
}

function storePath(url: string, storeHost: string): string | null {
  let parsed: URL;
  try {
    parsed = new URL(url);
  } catch {
    return null;
  }
  if (parsed.origin !== storeOrigin(storeHost)) return null;
  return parsed.pathname.replace(LOCALE, '') || '/';
}

export function loginUrl(storeHost: string): string {
  return `${storeOrigin(storeHost)}/auth/login?redirect_to=%2F`;
}

export function checkoutUrl(storeHost: string): string {
  return `${storeOrigin(storeHost)}/checkout`;
}

export function isLoginDone(url: string, storeHost: string): boolean {
  const path = storePath(url, storeHost);
  return path !== null && !/^\/(?:auth|sso|api)(?:\/|$)/.test(path);
}

export function orderCodeFromUrl(url: string, storeHost: string): string | null {
  const match = storePath(url, storeHost)?.match(THANK_YOU);
  if (!match) return null;
  try {
    return decodeURIComponent(match[1] ?? match[2]);
  } catch {
    return null; // a malformed %-escape in the path is not an order code
  }
}
