import { forwardRef, useEffect, useImperativeHandle, useRef, useState } from 'react';
import { AppState } from 'react-native';
import { WebView } from 'react-native-webview';
import { createStorefront, scriptsBridgeHtml, scriptsEventCall, storeOrigin, type ScriptsEvent } from '../index.js';

export type ScriptsBridgeHandle = { send: (event: ScriptsEvent, product: Record<string, unknown>, quantity?: number) => void };
type Props = { storeHost: string; scripts?: boolean };

const IDLE_MS = 30_000;
const HIDDEN = { position: 'absolute', left: -10, top: -10, width: 1, height: 1, opacity: 0 } as const;

/** Runs the store's tracking snippets in one hidden WebView so native pages report like the web storefront. */
export const ZidScriptsBridge = forwardRef<ScriptsBridgeHandle, Props>(function ZidScriptsBridge({ storeHost, scripts = true }, ref) {
  const [html, setHtml] = useState<string | null>(null);
  const [active, setActive] = useState(AppState.currentState === 'active');
  const [mounted, setMounted] = useState(false);
  const idle = useRef<ReturnType<typeof setTimeout> | undefined>(undefined);
  const view = useRef<InstanceType<typeof WebView> | null>(null);
  const pending = useRef<string[]>([]);
  const ready = useRef(false);
  const page = useRef<string | null | undefined>(undefined);

  useEffect(() => {
    page.current = scripts ? undefined : null;
    pending.current = [];
    if (!scripts) return;
    let cancelled = false;
    const resolve = (h: string | null) => {
      if (cancelled) return;
      page.current = h;
      if (h === null) pending.current = [];
      setHtml(h);
    };
    const frame = requestAnimationFrame(() => {
      const api = createStorefront(storeHost).storefront;
      Promise.all([api.storeScripts(), api.storeSettings()])
        .then(([payload, store]) => resolve(scriptsBridgeHtml(payload, String(store.uuid ?? ''))))
        .catch(() => resolve(null));
    });
    return () => { cancelled = true; cancelAnimationFrame(frame); };
  }, [storeHost, scripts]);

  // Android keeps WebView timers running in the background (react-native-webview ignores onHostPause), so unmount.
  useEffect(() => {
    const sub = AppState.addEventListener('change', (state) => setActive(state === 'active'));
    return () => { sub.remove(); clearTimeout(idle.current); };
  }, []);

  useImperativeHandle(ref, () => ({
    send(event, product, quantity) {
      if (page.current === null) return;
      const js = `${scriptsEventCall(event, product, quantity)}true;`;
      if (ready.current && active) view.current?.injectJavaScript(js);
      else pending.current.push(js);
      setMounted(true);
      clearTimeout(idle.current);
      idle.current = setTimeout(() => { ready.current = false; setMounted(false); }, IDLE_MS);
    },
  }), [html, active]);

  if (!scripts || !html || !active || !mounted) return null;
  return (
    <WebView
      ref={view}
      style={HIDDEN}
      source={{ html, baseUrl: storeOrigin(storeHost) }}
      sharedCookiesEnabled
      thirdPartyCookiesEnabled
      onLoadStart={() => { ready.current = false; }}
      onLoadEnd={() => {
        ready.current = true;
        for (const js of pending.current.splice(0)) view.current?.injectJavaScript(js);
      }}
    />
  );
});
