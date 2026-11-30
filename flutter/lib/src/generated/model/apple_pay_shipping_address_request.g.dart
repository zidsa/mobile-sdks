// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'apple_pay_shipping_address_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ApplePayShippingAddressRequest extends ApplePayShippingAddressRequest {
  @override
  final String cityName;
  @override
  final String? countryIso;
  @override
  final String? district;
  @override
  final String? lat;
  @override
  final String? lng;
  @override
  final String? postalCode;
  @override
  final String street;

  factory _$ApplePayShippingAddressRequest([
    void Function(ApplePayShippingAddressRequestBuilder)? updates,
  ]) => (ApplePayShippingAddressRequestBuilder()..update(updates))._build();

  _$ApplePayShippingAddressRequest._({
    required this.cityName,
    this.countryIso,
    this.district,
    this.lat,
    this.lng,
    this.postalCode,
    required this.street,
  }) : super._();
  @override
  ApplePayShippingAddressRequest rebuild(
    void Function(ApplePayShippingAddressRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ApplePayShippingAddressRequestBuilder toBuilder() =>
      ApplePayShippingAddressRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ApplePayShippingAddressRequest &&
        cityName == other.cityName &&
        countryIso == other.countryIso &&
        district == other.district &&
        lat == other.lat &&
        lng == other.lng &&
        postalCode == other.postalCode &&
        street == other.street;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, cityName.hashCode);
    _$hash = $jc(_$hash, countryIso.hashCode);
    _$hash = $jc(_$hash, district.hashCode);
    _$hash = $jc(_$hash, lat.hashCode);
    _$hash = $jc(_$hash, lng.hashCode);
    _$hash = $jc(_$hash, postalCode.hashCode);
    _$hash = $jc(_$hash, street.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ApplePayShippingAddressRequest')
          ..add('cityName', cityName)
          ..add('countryIso', countryIso)
          ..add('district', district)
          ..add('lat', lat)
          ..add('lng', lng)
          ..add('postalCode', postalCode)
          ..add('street', street))
        .toString();
  }
}

class ApplePayShippingAddressRequestBuilder
    implements
        Builder<
          ApplePayShippingAddressRequest,
          ApplePayShippingAddressRequestBuilder
        > {
  _$ApplePayShippingAddressRequest? _$v;

  String? _cityName;
  String? get cityName => _$this._cityName;
  set cityName(String? cityName) => _$this._cityName = cityName;

  String? _countryIso;
  String? get countryIso => _$this._countryIso;
  set countryIso(String? countryIso) => _$this._countryIso = countryIso;

  String? _district;
  String? get district => _$this._district;
  set district(String? district) => _$this._district = district;

  String? _lat;
  String? get lat => _$this._lat;
  set lat(String? lat) => _$this._lat = lat;

  String? _lng;
  String? get lng => _$this._lng;
  set lng(String? lng) => _$this._lng = lng;

  String? _postalCode;
  String? get postalCode => _$this._postalCode;
  set postalCode(String? postalCode) => _$this._postalCode = postalCode;

  String? _street;
  String? get street => _$this._street;
  set street(String? street) => _$this._street = street;

  ApplePayShippingAddressRequestBuilder() {
    ApplePayShippingAddressRequest._defaults(this);
  }

  ApplePayShippingAddressRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _cityName = $v.cityName;
      _countryIso = $v.countryIso;
      _district = $v.district;
      _lat = $v.lat;
      _lng = $v.lng;
      _postalCode = $v.postalCode;
      _street = $v.street;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ApplePayShippingAddressRequest other) {
    _$v = other as _$ApplePayShippingAddressRequest;
  }

  @override
  void update(void Function(ApplePayShippingAddressRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ApplePayShippingAddressRequest build() => _build();

  _$ApplePayShippingAddressRequest _build() {
    final _$result =
        _$v ??
        _$ApplePayShippingAddressRequest._(
          cityName: BuiltValueNullFieldError.checkNotNull(
            cityName,
            r'ApplePayShippingAddressRequest',
            'cityName',
          ),
          countryIso: countryIso,
          district: district,
          lat: lat,
          lng: lng,
          postalCode: postalCode,
          street: BuiltValueNullFieldError.checkNotNull(
            street,
            r'ApplePayShippingAddressRequest',
            'street',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
