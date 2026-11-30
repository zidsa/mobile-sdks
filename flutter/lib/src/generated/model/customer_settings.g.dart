// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_settings.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CustomerSettings extends CustomerSettings {
  @override
  final bool? gmapsInAddressEnabled;
  @override
  final bool? gmapsInAddressMandatory;
  @override
  final bool? gmapsOrSplEnabled;
  @override
  final BuiltMap<String, JsonObject?>? googleMaps;
  @override
  final bool? isCustomersEmailMandatory;
  @override
  final bool? loginByEmailEnabled;
  @override
  final bool? loginBySmsEnabled;
  @override
  final bool? loginByWhatsappEnabled;
  @override
  final bool? showLoginAsPopup;
  @override
  final bool? showMarketingConsentCheckboxInLogin;
  @override
  final bool? splInAddressEnabled;

  factory _$CustomerSettings([
    void Function(CustomerSettingsBuilder)? updates,
  ]) => (CustomerSettingsBuilder()..update(updates))._build();

  _$CustomerSettings._({
    this.gmapsInAddressEnabled,
    this.gmapsInAddressMandatory,
    this.gmapsOrSplEnabled,
    this.googleMaps,
    this.isCustomersEmailMandatory,
    this.loginByEmailEnabled,
    this.loginBySmsEnabled,
    this.loginByWhatsappEnabled,
    this.showLoginAsPopup,
    this.showMarketingConsentCheckboxInLogin,
    this.splInAddressEnabled,
  }) : super._();
  @override
  CustomerSettings rebuild(void Function(CustomerSettingsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CustomerSettingsBuilder toBuilder() =>
      CustomerSettingsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CustomerSettings &&
        gmapsInAddressEnabled == other.gmapsInAddressEnabled &&
        gmapsInAddressMandatory == other.gmapsInAddressMandatory &&
        gmapsOrSplEnabled == other.gmapsOrSplEnabled &&
        googleMaps == other.googleMaps &&
        isCustomersEmailMandatory == other.isCustomersEmailMandatory &&
        loginByEmailEnabled == other.loginByEmailEnabled &&
        loginBySmsEnabled == other.loginBySmsEnabled &&
        loginByWhatsappEnabled == other.loginByWhatsappEnabled &&
        showLoginAsPopup == other.showLoginAsPopup &&
        showMarketingConsentCheckboxInLogin ==
            other.showMarketingConsentCheckboxInLogin &&
        splInAddressEnabled == other.splInAddressEnabled;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, gmapsInAddressEnabled.hashCode);
    _$hash = $jc(_$hash, gmapsInAddressMandatory.hashCode);
    _$hash = $jc(_$hash, gmapsOrSplEnabled.hashCode);
    _$hash = $jc(_$hash, googleMaps.hashCode);
    _$hash = $jc(_$hash, isCustomersEmailMandatory.hashCode);
    _$hash = $jc(_$hash, loginByEmailEnabled.hashCode);
    _$hash = $jc(_$hash, loginBySmsEnabled.hashCode);
    _$hash = $jc(_$hash, loginByWhatsappEnabled.hashCode);
    _$hash = $jc(_$hash, showLoginAsPopup.hashCode);
    _$hash = $jc(_$hash, showMarketingConsentCheckboxInLogin.hashCode);
    _$hash = $jc(_$hash, splInAddressEnabled.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CustomerSettings')
          ..add('gmapsInAddressEnabled', gmapsInAddressEnabled)
          ..add('gmapsInAddressMandatory', gmapsInAddressMandatory)
          ..add('gmapsOrSplEnabled', gmapsOrSplEnabled)
          ..add('googleMaps', googleMaps)
          ..add('isCustomersEmailMandatory', isCustomersEmailMandatory)
          ..add('loginByEmailEnabled', loginByEmailEnabled)
          ..add('loginBySmsEnabled', loginBySmsEnabled)
          ..add('loginByWhatsappEnabled', loginByWhatsappEnabled)
          ..add('showLoginAsPopup', showLoginAsPopup)
          ..add(
            'showMarketingConsentCheckboxInLogin',
            showMarketingConsentCheckboxInLogin,
          )
          ..add('splInAddressEnabled', splInAddressEnabled))
        .toString();
  }
}

class CustomerSettingsBuilder
    implements Builder<CustomerSettings, CustomerSettingsBuilder> {
  _$CustomerSettings? _$v;

  bool? _gmapsInAddressEnabled;
  bool? get gmapsInAddressEnabled => _$this._gmapsInAddressEnabled;
  set gmapsInAddressEnabled(bool? gmapsInAddressEnabled) =>
      _$this._gmapsInAddressEnabled = gmapsInAddressEnabled;

  bool? _gmapsInAddressMandatory;
  bool? get gmapsInAddressMandatory => _$this._gmapsInAddressMandatory;
  set gmapsInAddressMandatory(bool? gmapsInAddressMandatory) =>
      _$this._gmapsInAddressMandatory = gmapsInAddressMandatory;

  bool? _gmapsOrSplEnabled;
  bool? get gmapsOrSplEnabled => _$this._gmapsOrSplEnabled;
  set gmapsOrSplEnabled(bool? gmapsOrSplEnabled) =>
      _$this._gmapsOrSplEnabled = gmapsOrSplEnabled;

  MapBuilder<String, JsonObject?>? _googleMaps;
  MapBuilder<String, JsonObject?> get googleMaps =>
      _$this._googleMaps ??= MapBuilder<String, JsonObject?>();
  set googleMaps(MapBuilder<String, JsonObject?>? googleMaps) =>
      _$this._googleMaps = googleMaps;

  bool? _isCustomersEmailMandatory;
  bool? get isCustomersEmailMandatory => _$this._isCustomersEmailMandatory;
  set isCustomersEmailMandatory(bool? isCustomersEmailMandatory) =>
      _$this._isCustomersEmailMandatory = isCustomersEmailMandatory;

  bool? _loginByEmailEnabled;
  bool? get loginByEmailEnabled => _$this._loginByEmailEnabled;
  set loginByEmailEnabled(bool? loginByEmailEnabled) =>
      _$this._loginByEmailEnabled = loginByEmailEnabled;

  bool? _loginBySmsEnabled;
  bool? get loginBySmsEnabled => _$this._loginBySmsEnabled;
  set loginBySmsEnabled(bool? loginBySmsEnabled) =>
      _$this._loginBySmsEnabled = loginBySmsEnabled;

  bool? _loginByWhatsappEnabled;
  bool? get loginByWhatsappEnabled => _$this._loginByWhatsappEnabled;
  set loginByWhatsappEnabled(bool? loginByWhatsappEnabled) =>
      _$this._loginByWhatsappEnabled = loginByWhatsappEnabled;

  bool? _showLoginAsPopup;
  bool? get showLoginAsPopup => _$this._showLoginAsPopup;
  set showLoginAsPopup(bool? showLoginAsPopup) =>
      _$this._showLoginAsPopup = showLoginAsPopup;

  bool? _showMarketingConsentCheckboxInLogin;
  bool? get showMarketingConsentCheckboxInLogin =>
      _$this._showMarketingConsentCheckboxInLogin;
  set showMarketingConsentCheckboxInLogin(
    bool? showMarketingConsentCheckboxInLogin,
  ) => _$this._showMarketingConsentCheckboxInLogin =
      showMarketingConsentCheckboxInLogin;

  bool? _splInAddressEnabled;
  bool? get splInAddressEnabled => _$this._splInAddressEnabled;
  set splInAddressEnabled(bool? splInAddressEnabled) =>
      _$this._splInAddressEnabled = splInAddressEnabled;

  CustomerSettingsBuilder() {
    CustomerSettings._defaults(this);
  }

  CustomerSettingsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _gmapsInAddressEnabled = $v.gmapsInAddressEnabled;
      _gmapsInAddressMandatory = $v.gmapsInAddressMandatory;
      _gmapsOrSplEnabled = $v.gmapsOrSplEnabled;
      _googleMaps = $v.googleMaps?.toBuilder();
      _isCustomersEmailMandatory = $v.isCustomersEmailMandatory;
      _loginByEmailEnabled = $v.loginByEmailEnabled;
      _loginBySmsEnabled = $v.loginBySmsEnabled;
      _loginByWhatsappEnabled = $v.loginByWhatsappEnabled;
      _showLoginAsPopup = $v.showLoginAsPopup;
      _showMarketingConsentCheckboxInLogin =
          $v.showMarketingConsentCheckboxInLogin;
      _splInAddressEnabled = $v.splInAddressEnabled;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CustomerSettings other) {
    _$v = other as _$CustomerSettings;
  }

  @override
  void update(void Function(CustomerSettingsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CustomerSettings build() => _build();

  _$CustomerSettings _build() {
    _$CustomerSettings _$result;
    try {
      _$result =
          _$v ??
          _$CustomerSettings._(
            gmapsInAddressEnabled: gmapsInAddressEnabled,
            gmapsInAddressMandatory: gmapsInAddressMandatory,
            gmapsOrSplEnabled: gmapsOrSplEnabled,
            googleMaps: _googleMaps?.build(),
            isCustomersEmailMandatory: isCustomersEmailMandatory,
            loginByEmailEnabled: loginByEmailEnabled,
            loginBySmsEnabled: loginBySmsEnabled,
            loginByWhatsappEnabled: loginByWhatsappEnabled,
            showLoginAsPopup: showLoginAsPopup,
            showMarketingConsentCheckboxInLogin:
                showMarketingConsentCheckboxInLogin,
            splInAddressEnabled: splInAddressEnabled,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'googleMaps';
        _googleMaps?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'CustomerSettings',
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
