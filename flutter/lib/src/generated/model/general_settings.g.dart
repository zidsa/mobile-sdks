// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'general_settings.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$GeneralSettings extends GeneralSettings {
  @override
  final StorefrontModelsAvailability? availability;
  @override
  final JsonObject? businessAddress;
  @override
  final bool? canUseCustomCss;
  @override
  final bool? canUseCustomJs;
  @override
  final bool? canUseCustomRobots;
  @override
  final bool? canUseSitemap;
  @override
  final String? commercialRegistrationNumber;
  @override
  final JsonObject? currency;
  @override
  final StorefrontModelsCity? defaultShippingDestination;
  @override
  final bool? googleFirstPartyTracking;
  @override
  final JsonObject? mazeed;
  @override
  final JsonObject? mobileAppTab;
  @override
  final BuiltMap<String, JsonObject?>? oneSignal;
  @override
  final StorefrontModelsCity? shippingDestination;
  @override
  final JsonObject? taxSettings;
  @override
  final bool? urlRedirectsEnabled;

  factory _$GeneralSettings([void Function(GeneralSettingsBuilder)? updates]) =>
      (GeneralSettingsBuilder()..update(updates))._build();

  _$GeneralSettings._({
    this.availability,
    this.businessAddress,
    this.canUseCustomCss,
    this.canUseCustomJs,
    this.canUseCustomRobots,
    this.canUseSitemap,
    this.commercialRegistrationNumber,
    this.currency,
    this.defaultShippingDestination,
    this.googleFirstPartyTracking,
    this.mazeed,
    this.mobileAppTab,
    this.oneSignal,
    this.shippingDestination,
    this.taxSettings,
    this.urlRedirectsEnabled,
  }) : super._();
  @override
  GeneralSettings rebuild(void Function(GeneralSettingsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GeneralSettingsBuilder toBuilder() => GeneralSettingsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GeneralSettings &&
        availability == other.availability &&
        businessAddress == other.businessAddress &&
        canUseCustomCss == other.canUseCustomCss &&
        canUseCustomJs == other.canUseCustomJs &&
        canUseCustomRobots == other.canUseCustomRobots &&
        canUseSitemap == other.canUseSitemap &&
        commercialRegistrationNumber == other.commercialRegistrationNumber &&
        currency == other.currency &&
        defaultShippingDestination == other.defaultShippingDestination &&
        googleFirstPartyTracking == other.googleFirstPartyTracking &&
        mazeed == other.mazeed &&
        mobileAppTab == other.mobileAppTab &&
        oneSignal == other.oneSignal &&
        shippingDestination == other.shippingDestination &&
        taxSettings == other.taxSettings &&
        urlRedirectsEnabled == other.urlRedirectsEnabled;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, availability.hashCode);
    _$hash = $jc(_$hash, businessAddress.hashCode);
    _$hash = $jc(_$hash, canUseCustomCss.hashCode);
    _$hash = $jc(_$hash, canUseCustomJs.hashCode);
    _$hash = $jc(_$hash, canUseCustomRobots.hashCode);
    _$hash = $jc(_$hash, canUseSitemap.hashCode);
    _$hash = $jc(_$hash, commercialRegistrationNumber.hashCode);
    _$hash = $jc(_$hash, currency.hashCode);
    _$hash = $jc(_$hash, defaultShippingDestination.hashCode);
    _$hash = $jc(_$hash, googleFirstPartyTracking.hashCode);
    _$hash = $jc(_$hash, mazeed.hashCode);
    _$hash = $jc(_$hash, mobileAppTab.hashCode);
    _$hash = $jc(_$hash, oneSignal.hashCode);
    _$hash = $jc(_$hash, shippingDestination.hashCode);
    _$hash = $jc(_$hash, taxSettings.hashCode);
    _$hash = $jc(_$hash, urlRedirectsEnabled.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GeneralSettings')
          ..add('availability', availability)
          ..add('businessAddress', businessAddress)
          ..add('canUseCustomCss', canUseCustomCss)
          ..add('canUseCustomJs', canUseCustomJs)
          ..add('canUseCustomRobots', canUseCustomRobots)
          ..add('canUseSitemap', canUseSitemap)
          ..add('commercialRegistrationNumber', commercialRegistrationNumber)
          ..add('currency', currency)
          ..add('defaultShippingDestination', defaultShippingDestination)
          ..add('googleFirstPartyTracking', googleFirstPartyTracking)
          ..add('mazeed', mazeed)
          ..add('mobileAppTab', mobileAppTab)
          ..add('oneSignal', oneSignal)
          ..add('shippingDestination', shippingDestination)
          ..add('taxSettings', taxSettings)
          ..add('urlRedirectsEnabled', urlRedirectsEnabled))
        .toString();
  }
}

class GeneralSettingsBuilder
    implements Builder<GeneralSettings, GeneralSettingsBuilder> {
  _$GeneralSettings? _$v;

  StorefrontModelsAvailabilityBuilder? _availability;
  StorefrontModelsAvailabilityBuilder get availability =>
      _$this._availability ??= StorefrontModelsAvailabilityBuilder();
  set availability(StorefrontModelsAvailabilityBuilder? availability) =>
      _$this._availability = availability;

  JsonObject? _businessAddress;
  JsonObject? get businessAddress => _$this._businessAddress;
  set businessAddress(JsonObject? businessAddress) =>
      _$this._businessAddress = businessAddress;

  bool? _canUseCustomCss;
  bool? get canUseCustomCss => _$this._canUseCustomCss;
  set canUseCustomCss(bool? canUseCustomCss) =>
      _$this._canUseCustomCss = canUseCustomCss;

  bool? _canUseCustomJs;
  bool? get canUseCustomJs => _$this._canUseCustomJs;
  set canUseCustomJs(bool? canUseCustomJs) =>
      _$this._canUseCustomJs = canUseCustomJs;

  bool? _canUseCustomRobots;
  bool? get canUseCustomRobots => _$this._canUseCustomRobots;
  set canUseCustomRobots(bool? canUseCustomRobots) =>
      _$this._canUseCustomRobots = canUseCustomRobots;

  bool? _canUseSitemap;
  bool? get canUseSitemap => _$this._canUseSitemap;
  set canUseSitemap(bool? canUseSitemap) =>
      _$this._canUseSitemap = canUseSitemap;

  String? _commercialRegistrationNumber;
  String? get commercialRegistrationNumber =>
      _$this._commercialRegistrationNumber;
  set commercialRegistrationNumber(String? commercialRegistrationNumber) =>
      _$this._commercialRegistrationNumber = commercialRegistrationNumber;

  JsonObject? _currency;
  JsonObject? get currency => _$this._currency;
  set currency(JsonObject? currency) => _$this._currency = currency;

  StorefrontModelsCityBuilder? _defaultShippingDestination;
  StorefrontModelsCityBuilder get defaultShippingDestination =>
      _$this._defaultShippingDestination ??= StorefrontModelsCityBuilder();
  set defaultShippingDestination(
    StorefrontModelsCityBuilder? defaultShippingDestination,
  ) => _$this._defaultShippingDestination = defaultShippingDestination;

  bool? _googleFirstPartyTracking;
  bool? get googleFirstPartyTracking => _$this._googleFirstPartyTracking;
  set googleFirstPartyTracking(bool? googleFirstPartyTracking) =>
      _$this._googleFirstPartyTracking = googleFirstPartyTracking;

  JsonObject? _mazeed;
  JsonObject? get mazeed => _$this._mazeed;
  set mazeed(JsonObject? mazeed) => _$this._mazeed = mazeed;

  JsonObject? _mobileAppTab;
  JsonObject? get mobileAppTab => _$this._mobileAppTab;
  set mobileAppTab(JsonObject? mobileAppTab) =>
      _$this._mobileAppTab = mobileAppTab;

  MapBuilder<String, JsonObject?>? _oneSignal;
  MapBuilder<String, JsonObject?> get oneSignal =>
      _$this._oneSignal ??= MapBuilder<String, JsonObject?>();
  set oneSignal(MapBuilder<String, JsonObject?>? oneSignal) =>
      _$this._oneSignal = oneSignal;

  StorefrontModelsCityBuilder? _shippingDestination;
  StorefrontModelsCityBuilder get shippingDestination =>
      _$this._shippingDestination ??= StorefrontModelsCityBuilder();
  set shippingDestination(StorefrontModelsCityBuilder? shippingDestination) =>
      _$this._shippingDestination = shippingDestination;

  JsonObject? _taxSettings;
  JsonObject? get taxSettings => _$this._taxSettings;
  set taxSettings(JsonObject? taxSettings) => _$this._taxSettings = taxSettings;

  bool? _urlRedirectsEnabled;
  bool? get urlRedirectsEnabled => _$this._urlRedirectsEnabled;
  set urlRedirectsEnabled(bool? urlRedirectsEnabled) =>
      _$this._urlRedirectsEnabled = urlRedirectsEnabled;

  GeneralSettingsBuilder() {
    GeneralSettings._defaults(this);
  }

  GeneralSettingsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _availability = $v.availability?.toBuilder();
      _businessAddress = $v.businessAddress;
      _canUseCustomCss = $v.canUseCustomCss;
      _canUseCustomJs = $v.canUseCustomJs;
      _canUseCustomRobots = $v.canUseCustomRobots;
      _canUseSitemap = $v.canUseSitemap;
      _commercialRegistrationNumber = $v.commercialRegistrationNumber;
      _currency = $v.currency;
      _defaultShippingDestination = $v.defaultShippingDestination?.toBuilder();
      _googleFirstPartyTracking = $v.googleFirstPartyTracking;
      _mazeed = $v.mazeed;
      _mobileAppTab = $v.mobileAppTab;
      _oneSignal = $v.oneSignal?.toBuilder();
      _shippingDestination = $v.shippingDestination?.toBuilder();
      _taxSettings = $v.taxSettings;
      _urlRedirectsEnabled = $v.urlRedirectsEnabled;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GeneralSettings other) {
    _$v = other as _$GeneralSettings;
  }

  @override
  void update(void Function(GeneralSettingsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GeneralSettings build() => _build();

  _$GeneralSettings _build() {
    _$GeneralSettings _$result;
    try {
      _$result =
          _$v ??
          _$GeneralSettings._(
            availability: _availability?.build(),
            businessAddress: businessAddress,
            canUseCustomCss: canUseCustomCss,
            canUseCustomJs: canUseCustomJs,
            canUseCustomRobots: canUseCustomRobots,
            canUseSitemap: canUseSitemap,
            commercialRegistrationNumber: commercialRegistrationNumber,
            currency: currency,
            defaultShippingDestination: _defaultShippingDestination?.build(),
            googleFirstPartyTracking: googleFirstPartyTracking,
            mazeed: mazeed,
            mobileAppTab: mobileAppTab,
            oneSignal: _oneSignal?.build(),
            shippingDestination: _shippingDestination?.build(),
            taxSettings: taxSettings,
            urlRedirectsEnabled: urlRedirectsEnabled,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'availability';
        _availability?.build();

        _$failedField = 'defaultShippingDestination';
        _defaultShippingDestination?.build();

        _$failedField = 'oneSignal';
        _oneSignal?.build();
        _$failedField = 'shippingDestination';
        _shippingDestination?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'GeneralSettings',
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
