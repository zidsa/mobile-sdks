import { Configuration } from './generated/runtime.js';
import { storefrontConfig } from './config.js';
import {
  AccountApi, AuthApi, BrandsApi, CategoriesApi, CheckoutApi, CountriesApi,
  EventsApi, LocationsApi, OrdersApi, ProductsApi, ReturnsApi, StorefrontApi, UCPApi,
} from './generated/apis/index.js';

export interface Storefront {
  config: Configuration;
  account: AccountApi;
  auth: AuthApi;
  brands: BrandsApi;
  categories: CategoriesApi;
  checkout: CheckoutApi;
  countries: CountriesApi;
  events: EventsApi;
  locations: LocationsApi;
  orders: OrdersApi;
  products: ProductsApi;
  returns: ReturnsApi;
  storefront: StorefrontApi;
  ucp: UCPApi;
}

export function createStorefront(storeHost: string, params: Parameters<typeof storefrontConfig>[1] = {}): Storefront {
  const config = storefrontConfig(storeHost, params);
  return {
    config,
    account: new AccountApi(config),
    auth: new AuthApi(config),
    brands: new BrandsApi(config),
    categories: new CategoriesApi(config),
    checkout: new CheckoutApi(config),
    countries: new CountriesApi(config),
    events: new EventsApi(config),
    locations: new LocationsApi(config),
    orders: new OrdersApi(config),
    products: new ProductsApi(config),
    returns: new ReturnsApi(config),
    storefront: new StorefrontApi(config),
    ucp: new UCPApi(config),
  };
}
