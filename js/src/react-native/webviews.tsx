import { useRef } from 'react';
import { WebView, type WebViewNavigation, type WebViewProps } from 'react-native-webview';
import { checkoutUrl, isLoginDone, loginUrl, orderCodeFromUrl } from '../index.js';

type StoreWebViewProps = Omit<WebViewProps, 'source'> & { storeHost: string };

// The WebView and fetch share one cookie jar (iOS: sharedCookiesEnabled; Android: the app's CookieManager),
// so the Vitrin session the shopper gets here is the one every API call sends.
const SHARED_COOKIES = { sharedCookiesEnabled: true, thirdPartyCookiesEnabled: true } as const;

function useOnce<T>(callback: (value: T) => void) {
  const fired = useRef(false);
  return (value: T) => {
    if (fired.current) return;
    fired.current = true;
    callback(value);
  };
}

export function ZidLoginWebView({ storeHost, onLogin, ...props }: StoreWebViewProps & { onLogin: () => void }) {
  const done = useOnce(onLogin);
  return (
    <WebView
      {...props}
      {...SHARED_COOKIES}
      source={{ uri: loginUrl(storeHost) }}
      onNavigationStateChange={(nav: WebViewNavigation): void => {
        props.onNavigationStateChange?.(nav);
        if (!nav.loading && isLoginDone(nav.url, storeHost)) done(undefined);
      }}
    />
  );
}

export function ZidCheckoutWebView({ storeHost, onOrder, ...props }: StoreWebViewProps & { onOrder: (orderCode: string) => void }) {
  const done = useOnce(onOrder);
  return (
    <WebView
      {...props}
      {...SHARED_COOKIES}
      source={{ uri: checkoutUrl(storeHost) }}
      onNavigationStateChange={(nav: WebViewNavigation): void => {
        props.onNavigationStateChange?.(nav);
        const code = orderCodeFromUrl(nav.url, storeHost);
        if (code) done(code);
      }}
    />
  );
}
