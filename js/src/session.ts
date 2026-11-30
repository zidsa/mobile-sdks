import type { ConfigurationParameters, Middleware, RequestContext, ResponseContext } from './generated/runtime.js';

export const SESSION_COOKIE = 'session';

const SESSION_RE = new RegExp(`(?:^|,\\s*)${SESSION_COOKIE}=([^;]+)`);
const SESSION_CLEAR_RE = new RegExp(`(?:^|,\\s*)${SESSION_COOKIE}=(?:;|deleted(?:;|$)|$)`, 'i');

export interface SessionStore {
  get(): string | null;
  set(value: string | null): void;
}

export function memorySession(initial: string | null = null): SessionStore {
  let value = initial;
  return { get: () => value, set: (v) => { value = v; } };
}

export function sessionMiddleware(store: SessionStore): Middleware {
  return {
    pre: async (context: RequestContext) => {
      const session = store.get();
      if (!session) return;
      const headers = new Headers(context.init.headers as HeadersInit);
      const existing = headers.get('cookie');
      headers.set('cookie', existing ? `${existing}; ${SESSION_COOKIE}=${session}` : `${SESSION_COOKIE}=${session}`);
      context.init.headers = headers;
    },
    post: async (context: ResponseContext) => {
      const setCookie = context.response.headers.get('set-cookie');
      if (!setCookie) return;
      if (SESSION_CLEAR_RE.test(setCookie)) return store.set(null);
      const match = setCookie.match(SESSION_RE);
      if (match) store.set(decodeURIComponent(match[1]));
    },
  };
}

export function sessionFromCookie(cookie: string | null | undefined): string | null {
  if (!cookie) return null;
  const match = cookie.match(new RegExp(`(?:^|;\\s*)${SESSION_COOKIE}=([^;]+)`));
  return match ? decodeURIComponent(match[1]) : null;
}
