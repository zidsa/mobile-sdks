// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'store_settings.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$StoreSettings extends StoreSettings {
  @override
  final JsonObject? aboutUs;
  @override
  final AnnouncementBar? announcementBar;
  @override
  final BuiltMap<String, JsonObject?>? appScriptsBundle;
  @override
  final BuiltList<ShippingBadgeSetting>? badges;
  @override
  final BlogSettings? blog;
  @override
  final Branding branding;
  @override
  final BrandsSettings? brands;
  @override
  final JsonObject? cacheTimestamp;
  @override
  final CheckoutSettings checkout;
  @override
  final Contact contact;
  @override
  final CustomerSettings customers;
  @override
  final BuiltList<AppScript>? externalScripts;
  @override
  final GeneralSettings general;
  @override
  final bool hasCapi;
  @override
  final JsonObject? menus;
  @override
  final JsonObject? policies;
  @override
  final ProductLandingPagesSettings? productLandingPages;
  @override
  final ProductsSettings products;
  @override
  final SeoPages? seoPages;
  @override
  final ZoneSettings? zones;

  factory _$StoreSettings([void Function(StoreSettingsBuilder)? updates]) =>
      (StoreSettingsBuilder()..update(updates))._build();

  _$StoreSettings._({
    this.aboutUs,
    this.announcementBar,
    this.appScriptsBundle,
    this.badges,
    this.blog,
    required this.branding,
    this.brands,
    this.cacheTimestamp,
    required this.checkout,
    required this.contact,
    required this.customers,
    this.externalScripts,
    required this.general,
    required this.hasCapi,
    this.menus,
    this.policies,
    this.productLandingPages,
    required this.products,
    this.seoPages,
    this.zones,
  }) : super._();
  @override
  StoreSettings rebuild(void Function(StoreSettingsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  StoreSettingsBuilder toBuilder() => StoreSettingsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is StoreSettings &&
        aboutUs == other.aboutUs &&
        announcementBar == other.announcementBar &&
        appScriptsBundle == other.appScriptsBundle &&
        badges == other.badges &&
        blog == other.blog &&
        branding == other.branding &&
        brands == other.brands &&
        cacheTimestamp == other.cacheTimestamp &&
        checkout == other.checkout &&
        contact == other.contact &&
        customers == other.customers &&
        externalScripts == other.externalScripts &&
        general == other.general &&
        hasCapi == other.hasCapi &&
        menus == other.menus &&
        policies == other.policies &&
        productLandingPages == other.productLandingPages &&
        products == other.products &&
        seoPages == other.seoPages &&
        zones == other.zones;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, aboutUs.hashCode);
    _$hash = $jc(_$hash, announcementBar.hashCode);
    _$hash = $jc(_$hash, appScriptsBundle.hashCode);
    _$hash = $jc(_$hash, badges.hashCode);
    _$hash = $jc(_$hash, blog.hashCode);
    _$hash = $jc(_$hash, branding.hashCode);
    _$hash = $jc(_$hash, brands.hashCode);
    _$hash = $jc(_$hash, cacheTimestamp.hashCode);
    _$hash = $jc(_$hash, checkout.hashCode);
    _$hash = $jc(_$hash, contact.hashCode);
    _$hash = $jc(_$hash, customers.hashCode);
    _$hash = $jc(_$hash, externalScripts.hashCode);
    _$hash = $jc(_$hash, general.hashCode);
    _$hash = $jc(_$hash, hasCapi.hashCode);
    _$hash = $jc(_$hash, menus.hashCode);
    _$hash = $jc(_$hash, policies.hashCode);
    _$hash = $jc(_$hash, productLandingPages.hashCode);
    _$hash = $jc(_$hash, products.hashCode);
    _$hash = $jc(_$hash, seoPages.hashCode);
    _$hash = $jc(_$hash, zones.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'StoreSettings')
          ..add('aboutUs', aboutUs)
          ..add('announcementBar', announcementBar)
          ..add('appScriptsBundle', appScriptsBundle)
          ..add('badges', badges)
          ..add('blog', blog)
          ..add('branding', branding)
          ..add('brands', brands)
          ..add('cacheTimestamp', cacheTimestamp)
          ..add('checkout', checkout)
          ..add('contact', contact)
          ..add('customers', customers)
          ..add('externalScripts', externalScripts)
          ..add('general', general)
          ..add('hasCapi', hasCapi)
          ..add('menus', menus)
          ..add('policies', policies)
          ..add('productLandingPages', productLandingPages)
          ..add('products', products)
          ..add('seoPages', seoPages)
          ..add('zones', zones))
        .toString();
  }
}

class StoreSettingsBuilder
    implements Builder<StoreSettings, StoreSettingsBuilder> {
  _$StoreSettings? _$v;

  JsonObject? _aboutUs;
  JsonObject? get aboutUs => _$this._aboutUs;
  set aboutUs(JsonObject? aboutUs) => _$this._aboutUs = aboutUs;

  AnnouncementBarBuilder? _announcementBar;
  AnnouncementBarBuilder get announcementBar =>
      _$this._announcementBar ??= AnnouncementBarBuilder();
  set announcementBar(AnnouncementBarBuilder? announcementBar) =>
      _$this._announcementBar = announcementBar;

  MapBuilder<String, JsonObject?>? _appScriptsBundle;
  MapBuilder<String, JsonObject?> get appScriptsBundle =>
      _$this._appScriptsBundle ??= MapBuilder<String, JsonObject?>();
  set appScriptsBundle(MapBuilder<String, JsonObject?>? appScriptsBundle) =>
      _$this._appScriptsBundle = appScriptsBundle;

  ListBuilder<ShippingBadgeSetting>? _badges;
  ListBuilder<ShippingBadgeSetting> get badges =>
      _$this._badges ??= ListBuilder<ShippingBadgeSetting>();
  set badges(ListBuilder<ShippingBadgeSetting>? badges) =>
      _$this._badges = badges;

  BlogSettingsBuilder? _blog;
  BlogSettingsBuilder get blog => _$this._blog ??= BlogSettingsBuilder();
  set blog(BlogSettingsBuilder? blog) => _$this._blog = blog;

  BrandingBuilder? _branding;
  BrandingBuilder get branding => _$this._branding ??= BrandingBuilder();
  set branding(BrandingBuilder? branding) => _$this._branding = branding;

  BrandsSettingsBuilder? _brands;
  BrandsSettingsBuilder get brands =>
      _$this._brands ??= BrandsSettingsBuilder();
  set brands(BrandsSettingsBuilder? brands) => _$this._brands = brands;

  JsonObject? _cacheTimestamp;
  JsonObject? get cacheTimestamp => _$this._cacheTimestamp;
  set cacheTimestamp(JsonObject? cacheTimestamp) =>
      _$this._cacheTimestamp = cacheTimestamp;

  CheckoutSettingsBuilder? _checkout;
  CheckoutSettingsBuilder get checkout =>
      _$this._checkout ??= CheckoutSettingsBuilder();
  set checkout(CheckoutSettingsBuilder? checkout) =>
      _$this._checkout = checkout;

  ContactBuilder? _contact;
  ContactBuilder get contact => _$this._contact ??= ContactBuilder();
  set contact(ContactBuilder? contact) => _$this._contact = contact;

  CustomerSettingsBuilder? _customers;
  CustomerSettingsBuilder get customers =>
      _$this._customers ??= CustomerSettingsBuilder();
  set customers(CustomerSettingsBuilder? customers) =>
      _$this._customers = customers;

  ListBuilder<AppScript>? _externalScripts;
  ListBuilder<AppScript> get externalScripts =>
      _$this._externalScripts ??= ListBuilder<AppScript>();
  set externalScripts(ListBuilder<AppScript>? externalScripts) =>
      _$this._externalScripts = externalScripts;

  GeneralSettingsBuilder? _general;
  GeneralSettingsBuilder get general =>
      _$this._general ??= GeneralSettingsBuilder();
  set general(GeneralSettingsBuilder? general) => _$this._general = general;

  bool? _hasCapi;
  bool? get hasCapi => _$this._hasCapi;
  set hasCapi(bool? hasCapi) => _$this._hasCapi = hasCapi;

  JsonObject? _menus;
  JsonObject? get menus => _$this._menus;
  set menus(JsonObject? menus) => _$this._menus = menus;

  JsonObject? _policies;
  JsonObject? get policies => _$this._policies;
  set policies(JsonObject? policies) => _$this._policies = policies;

  ProductLandingPagesSettingsBuilder? _productLandingPages;
  ProductLandingPagesSettingsBuilder get productLandingPages =>
      _$this._productLandingPages ??= ProductLandingPagesSettingsBuilder();
  set productLandingPages(
    ProductLandingPagesSettingsBuilder? productLandingPages,
  ) => _$this._productLandingPages = productLandingPages;

  ProductsSettingsBuilder? _products;
  ProductsSettingsBuilder get products =>
      _$this._products ??= ProductsSettingsBuilder();
  set products(ProductsSettingsBuilder? products) =>
      _$this._products = products;

  SeoPagesBuilder? _seoPages;
  SeoPagesBuilder get seoPages => _$this._seoPages ??= SeoPagesBuilder();
  set seoPages(SeoPagesBuilder? seoPages) => _$this._seoPages = seoPages;

  ZoneSettingsBuilder? _zones;
  ZoneSettingsBuilder get zones => _$this._zones ??= ZoneSettingsBuilder();
  set zones(ZoneSettingsBuilder? zones) => _$this._zones = zones;

  StoreSettingsBuilder() {
    StoreSettings._defaults(this);
  }

  StoreSettingsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _aboutUs = $v.aboutUs;
      _announcementBar = $v.announcementBar?.toBuilder();
      _appScriptsBundle = $v.appScriptsBundle?.toBuilder();
      _badges = $v.badges?.toBuilder();
      _blog = $v.blog?.toBuilder();
      _branding = $v.branding.toBuilder();
      _brands = $v.brands?.toBuilder();
      _cacheTimestamp = $v.cacheTimestamp;
      _checkout = $v.checkout.toBuilder();
      _contact = $v.contact.toBuilder();
      _customers = $v.customers.toBuilder();
      _externalScripts = $v.externalScripts?.toBuilder();
      _general = $v.general.toBuilder();
      _hasCapi = $v.hasCapi;
      _menus = $v.menus;
      _policies = $v.policies;
      _productLandingPages = $v.productLandingPages?.toBuilder();
      _products = $v.products.toBuilder();
      _seoPages = $v.seoPages?.toBuilder();
      _zones = $v.zones?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(StoreSettings other) {
    _$v = other as _$StoreSettings;
  }

  @override
  void update(void Function(StoreSettingsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  StoreSettings build() => _build();

  _$StoreSettings _build() {
    _$StoreSettings _$result;
    try {
      _$result =
          _$v ??
          _$StoreSettings._(
            aboutUs: aboutUs,
            announcementBar: _announcementBar?.build(),
            appScriptsBundle: _appScriptsBundle?.build(),
            badges: _badges?.build(),
            blog: _blog?.build(),
            branding: branding.build(),
            brands: _brands?.build(),
            cacheTimestamp: cacheTimestamp,
            checkout: checkout.build(),
            contact: contact.build(),
            customers: customers.build(),
            externalScripts: _externalScripts?.build(),
            general: general.build(),
            hasCapi: BuiltValueNullFieldError.checkNotNull(
              hasCapi,
              r'StoreSettings',
              'hasCapi',
            ),
            menus: menus,
            policies: policies,
            productLandingPages: _productLandingPages?.build(),
            products: products.build(),
            seoPages: _seoPages?.build(),
            zones: _zones?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'announcementBar';
        _announcementBar?.build();
        _$failedField = 'appScriptsBundle';
        _appScriptsBundle?.build();
        _$failedField = 'badges';
        _badges?.build();
        _$failedField = 'blog';
        _blog?.build();
        _$failedField = 'branding';
        branding.build();
        _$failedField = 'brands';
        _brands?.build();

        _$failedField = 'checkout';
        checkout.build();
        _$failedField = 'contact';
        contact.build();
        _$failedField = 'customers';
        customers.build();
        _$failedField = 'externalScripts';
        _externalScripts?.build();
        _$failedField = 'general';
        general.build();

        _$failedField = 'productLandingPages';
        _productLandingPages?.build();
        _$failedField = 'products';
        products.build();
        _$failedField = 'seoPages';
        _seoPages?.build();
        _$failedField = 'zones';
        _zones?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'StoreSettings',
          _$failedField,
          e.toString(),
        );
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
