// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tax_settings.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TaxSettings extends TaxSettings {
  @override
  final bool? canUseTax;
  @override
  final CommonModelsCountry? country;
  @override
  final String? id;
  @override
  final bool? isCertificateVisible;
  @override
  final bool? isShippingFeeIncludedInTax;
  @override
  final bool? isTaxIncludedInProductPrice;
  @override
  final bool? isTaxNumberVisible;
  @override
  final bool? isTaxSelfPaid;
  @override
  final BuiltMap<String, JsonObject?>? settings;
  @override
  final bool? taxActivate;
  @override
  final String? taxNumber;
  @override
  final num? taxPercentage;
  @override
  final String? taxPercentageFormatted;
  @override
  final String? taxRegistrationCertificate;

  factory _$TaxSettings([void Function(TaxSettingsBuilder)? updates]) =>
      (TaxSettingsBuilder()..update(updates))._build();

  _$TaxSettings._({
    this.canUseTax,
    this.country,
    this.id,
    this.isCertificateVisible,
    this.isShippingFeeIncludedInTax,
    this.isTaxIncludedInProductPrice,
    this.isTaxNumberVisible,
    this.isTaxSelfPaid,
    this.settings,
    this.taxActivate,
    this.taxNumber,
    this.taxPercentage,
    this.taxPercentageFormatted,
    this.taxRegistrationCertificate,
  }) : super._();
  @override
  TaxSettings rebuild(void Function(TaxSettingsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TaxSettingsBuilder toBuilder() => TaxSettingsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TaxSettings &&
        canUseTax == other.canUseTax &&
        country == other.country &&
        id == other.id &&
        isCertificateVisible == other.isCertificateVisible &&
        isShippingFeeIncludedInTax == other.isShippingFeeIncludedInTax &&
        isTaxIncludedInProductPrice == other.isTaxIncludedInProductPrice &&
        isTaxNumberVisible == other.isTaxNumberVisible &&
        isTaxSelfPaid == other.isTaxSelfPaid &&
        settings == other.settings &&
        taxActivate == other.taxActivate &&
        taxNumber == other.taxNumber &&
        taxPercentage == other.taxPercentage &&
        taxPercentageFormatted == other.taxPercentageFormatted &&
        taxRegistrationCertificate == other.taxRegistrationCertificate;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, canUseTax.hashCode);
    _$hash = $jc(_$hash, country.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, isCertificateVisible.hashCode);
    _$hash = $jc(_$hash, isShippingFeeIncludedInTax.hashCode);
    _$hash = $jc(_$hash, isTaxIncludedInProductPrice.hashCode);
    _$hash = $jc(_$hash, isTaxNumberVisible.hashCode);
    _$hash = $jc(_$hash, isTaxSelfPaid.hashCode);
    _$hash = $jc(_$hash, settings.hashCode);
    _$hash = $jc(_$hash, taxActivate.hashCode);
    _$hash = $jc(_$hash, taxNumber.hashCode);
    _$hash = $jc(_$hash, taxPercentage.hashCode);
    _$hash = $jc(_$hash, taxPercentageFormatted.hashCode);
    _$hash = $jc(_$hash, taxRegistrationCertificate.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TaxSettings')
          ..add('canUseTax', canUseTax)
          ..add('country', country)
          ..add('id', id)
          ..add('isCertificateVisible', isCertificateVisible)
          ..add('isShippingFeeIncludedInTax', isShippingFeeIncludedInTax)
          ..add('isTaxIncludedInProductPrice', isTaxIncludedInProductPrice)
          ..add('isTaxNumberVisible', isTaxNumberVisible)
          ..add('isTaxSelfPaid', isTaxSelfPaid)
          ..add('settings', settings)
          ..add('taxActivate', taxActivate)
          ..add('taxNumber', taxNumber)
          ..add('taxPercentage', taxPercentage)
          ..add('taxPercentageFormatted', taxPercentageFormatted)
          ..add('taxRegistrationCertificate', taxRegistrationCertificate))
        .toString();
  }
}

class TaxSettingsBuilder implements Builder<TaxSettings, TaxSettingsBuilder> {
  _$TaxSettings? _$v;

  bool? _canUseTax;
  bool? get canUseTax => _$this._canUseTax;
  set canUseTax(bool? canUseTax) => _$this._canUseTax = canUseTax;

  CommonModelsCountryBuilder? _country;
  CommonModelsCountryBuilder get country =>
      _$this._country ??= CommonModelsCountryBuilder();
  set country(CommonModelsCountryBuilder? country) => _$this._country = country;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  bool? _isCertificateVisible;
  bool? get isCertificateVisible => _$this._isCertificateVisible;
  set isCertificateVisible(bool? isCertificateVisible) =>
      _$this._isCertificateVisible = isCertificateVisible;

  bool? _isShippingFeeIncludedInTax;
  bool? get isShippingFeeIncludedInTax => _$this._isShippingFeeIncludedInTax;
  set isShippingFeeIncludedInTax(bool? isShippingFeeIncludedInTax) =>
      _$this._isShippingFeeIncludedInTax = isShippingFeeIncludedInTax;

  bool? _isTaxIncludedInProductPrice;
  bool? get isTaxIncludedInProductPrice => _$this._isTaxIncludedInProductPrice;
  set isTaxIncludedInProductPrice(bool? isTaxIncludedInProductPrice) =>
      _$this._isTaxIncludedInProductPrice = isTaxIncludedInProductPrice;

  bool? _isTaxNumberVisible;
  bool? get isTaxNumberVisible => _$this._isTaxNumberVisible;
  set isTaxNumberVisible(bool? isTaxNumberVisible) =>
      _$this._isTaxNumberVisible = isTaxNumberVisible;

  bool? _isTaxSelfPaid;
  bool? get isTaxSelfPaid => _$this._isTaxSelfPaid;
  set isTaxSelfPaid(bool? isTaxSelfPaid) =>
      _$this._isTaxSelfPaid = isTaxSelfPaid;

  MapBuilder<String, JsonObject?>? _settings;
  MapBuilder<String, JsonObject?> get settings =>
      _$this._settings ??= MapBuilder<String, JsonObject?>();
  set settings(MapBuilder<String, JsonObject?>? settings) =>
      _$this._settings = settings;

  bool? _taxActivate;
  bool? get taxActivate => _$this._taxActivate;
  set taxActivate(bool? taxActivate) => _$this._taxActivate = taxActivate;

  String? _taxNumber;
  String? get taxNumber => _$this._taxNumber;
  set taxNumber(String? taxNumber) => _$this._taxNumber = taxNumber;

  num? _taxPercentage;
  num? get taxPercentage => _$this._taxPercentage;
  set taxPercentage(num? taxPercentage) =>
      _$this._taxPercentage = taxPercentage;

  String? _taxPercentageFormatted;
  String? get taxPercentageFormatted => _$this._taxPercentageFormatted;
  set taxPercentageFormatted(String? taxPercentageFormatted) =>
      _$this._taxPercentageFormatted = taxPercentageFormatted;

  String? _taxRegistrationCertificate;
  String? get taxRegistrationCertificate => _$this._taxRegistrationCertificate;
  set taxRegistrationCertificate(String? taxRegistrationCertificate) =>
      _$this._taxRegistrationCertificate = taxRegistrationCertificate;

  TaxSettingsBuilder() {
    TaxSettings._defaults(this);
  }

  TaxSettingsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _canUseTax = $v.canUseTax;
      _country = $v.country?.toBuilder();
      _id = $v.id;
      _isCertificateVisible = $v.isCertificateVisible;
      _isShippingFeeIncludedInTax = $v.isShippingFeeIncludedInTax;
      _isTaxIncludedInProductPrice = $v.isTaxIncludedInProductPrice;
      _isTaxNumberVisible = $v.isTaxNumberVisible;
      _isTaxSelfPaid = $v.isTaxSelfPaid;
      _settings = $v.settings?.toBuilder();
      _taxActivate = $v.taxActivate;
      _taxNumber = $v.taxNumber;
      _taxPercentage = $v.taxPercentage;
      _taxPercentageFormatted = $v.taxPercentageFormatted;
      _taxRegistrationCertificate = $v.taxRegistrationCertificate;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TaxSettings other) {
    _$v = other as _$TaxSettings;
  }

  @override
  void update(void Function(TaxSettingsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TaxSettings build() => _build();

  _$TaxSettings _build() {
    _$TaxSettings _$result;
    try {
      _$result =
          _$v ??
          _$TaxSettings._(
            canUseTax: canUseTax,
            country: _country?.build(),
            id: id,
            isCertificateVisible: isCertificateVisible,
            isShippingFeeIncludedInTax: isShippingFeeIncludedInTax,
            isTaxIncludedInProductPrice: isTaxIncludedInProductPrice,
            isTaxNumberVisible: isTaxNumberVisible,
            isTaxSelfPaid: isTaxSelfPaid,
            settings: _settings?.build(),
            taxActivate: taxActivate,
            taxNumber: taxNumber,
            taxPercentage: taxPercentage,
            taxPercentageFormatted: taxPercentageFormatted,
            taxRegistrationCertificate: taxRegistrationCertificate,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'country';
        _country?.build();

        _$failedField = 'settings';
        _settings?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'TaxSettings',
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
