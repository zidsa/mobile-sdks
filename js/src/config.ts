import { Configuration, type ConfigurationParameters, type Middleware } from './generated/runtime.js';

// Vitrin picks the store from the request's Host header, so the API origin is always the store's own domain.
export function storeApiBase(storeHost: string): string {
  const trimmed = storeHost.trim().replace(/^https?:\/\//i, '').replace(/\/.*$/, '');
  if (!trimmed) throw new Error('storeHost is empty');
  return `https://${trimmed}/api/v1`;
}

// React Native's fetch drops a URLSearchParams body, so form writes go out as a plain string with their type.
const formBodyAsString: Middleware = {
  pre: async ({ init }) => {
    if (!(init.body instanceof URLSearchParams)) return;
    const headers = new Headers(init.headers as HeadersInit);
    headers.set('Content-Type', 'application/x-www-form-urlencoded;charset=UTF-8');
    init.headers = headers;
    init.body = init.body.toString();
  },
};

export function storefrontConfig(storeHost: string, params: ConfigurationParameters = {}): Configuration {
  return new Configuration({ credentials: 'include', ...params, middleware: [formBodyAsString, ...(params.middleware ?? [])], basePath: storeApiBase(storeHost) });
}
