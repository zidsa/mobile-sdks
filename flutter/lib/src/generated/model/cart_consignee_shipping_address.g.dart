// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_consignee_shipping_address.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CartConsigneeShippingAddress extends CartConsigneeShippingAddress {
  @override
  final String? additionalNumber;
  @override
  final String? buildingNumber;
  @override
  final int cityId;
  @override
  final String? cityName;
  @override
  final String? countryCode;
  @override
  final int countryId;
  @override
  final String district;
  @override
  final String? email;
  @override
  final JsonObject? latitude;
  @override
  final JsonObject? longitude;
  @override
  final String? mobileNumber;
  @override
  final String? name;
  @override
  final String? postcode;
  @override
  final String? shortAddress;
  @override
  final String? street;

  factory _$CartConsigneeShippingAddress([
    void Function(CartConsigneeShippingAddressBuilder)? updates,
  ]) => (CartConsigneeShippingAddressBuilder()..update(updates))._build();

  _$CartConsigneeShippingAddress._({
    this.additionalNumber,
    this.buildingNumber,
    required this.cityId,
    this.cityName,
    this.countryCode,
    required this.countryId,
    required this.district,
    this.email,
    this.latitude,
    this.longitude,
    this.mobileNumber,
    this.name,
    this.postcode,
    this.shortAddress,
    this.street,
  }) : super._();
  @override
  CartConsigneeShippingAddress rebuild(
    void Function(CartConsigneeShippingAddressBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  CartConsigneeShippingAddressBuilder toBuilder() =>
      CartConsigneeShippingAddressBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CartConsigneeShippingAddress &&
        additionalNumber == other.additionalNumber &&
        buildingNumber == other.buildingNumber &&
        cityId == other.cityId &&
        cityName == other.cityName &&
        countryCode == other.countryCode &&
        countryId == other.countryId &&
        district == other.district &&
        email == other.email &&
        latitude == other.latitude &&
        longitude == other.longitude &&
        mobileNumber == other.mobileNumber &&
        name == other.name &&
        postcode == other.postcode &&
        shortAddress == other.shortAddress &&
        street == other.street;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, additionalNumber.hashCode);
    _$hash = $jc(_$hash, buildingNumber.hashCode);
    _$hash = $jc(_$hash, cityId.hashCode);
    _$hash = $jc(_$hash, cityName.hashCode);
    _$hash = $jc(_$hash, countryCode.hashCode);
    _$hash = $jc(_$hash, countryId.hashCode);
    _$hash = $jc(_$hash, district.hashCode);
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, latitude.hashCode);
    _$hash = $jc(_$hash, longitude.hashCode);
    _$hash = $jc(_$hash, mobileNumber.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, postcode.hashCode);
    _$hash = $jc(_$hash, shortAddress.hashCode);
    _$hash = $jc(_$hash, street.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CartConsigneeShippingAddress')
          ..add('additionalNumber', additionalNumber)
          ..add('buildingNumber', buildingNumber)
          ..add('cityId', cityId)
          ..add('cityName', cityName)
          ..add('countryCode', countryCode)
          ..add('countryId', countryId)
          ..add('district', district)
          ..add('email', email)
          ..add('latitude', latitude)
          ..add('longitude', longitude)
          ..add('mobileNumber', mobileNumber)
          ..add('name', name)
          ..add('postcode', postcode)
          ..add('shortAddress', shortAddress)
          ..add('street', street))
        .toString();
  }
}

class CartConsigneeShippingAddressBuilder
    implements
        Builder<
          CartConsigneeShippingAddress,
          CartConsigneeShippingAddressBuilder
        > {
  _$CartConsigneeShippingAddress? _$v;

  String? _additionalNumber;
  String? get additionalNumber => _$this._additionalNumber;
  set additionalNumber(String? additionalNumber) =>
      _$this._additionalNumber = additionalNumber;

  String? _buildingNumber;
  String? get buildingNumber => _$this._buildingNumber;
  set buildingNumber(String? buildingNumber) =>
      _$this._buildingNumber = buildingNumber;

  int? _cityId;
  int? get cityId => _$this._cityId;
  set cityId(int? cityId) => _$this._cityId = cityId;

  String? _cityName;
  String? get cityName => _$this._cityName;
  set cityName(String? cityName) => _$this._cityName = cityName;

  String? _countryCode;
  String? get countryCode => _$this._countryCode;
  set countryCode(String? countryCode) => _$this._countryCode = countryCode;

  int? _countryId;
  int? get countryId => _$this._countryId;
  set countryId(int? countryId) => _$this._countryId = countryId;

  String? _district;
  String? get district => _$this._district;
  set district(String? district) => _$this._district = district;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  JsonObject? _latitude;
  JsonObject? get latitude => _$this._latitude;
  set latitude(JsonObject? latitude) => _$this._latitude = latitude;

  JsonObject? _longitude;
  JsonObject? get longitude => _$this._longitude;
  set longitude(JsonObject? longitude) => _$this._longitude = longitude;

  String? _mobileNumber;
  String? get mobileNumber => _$this._mobileNumber;
  set mobileNumber(String? mobileNumber) => _$this._mobileNumber = mobileNumber;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _postcode;
  String? get postcode => _$this._postcode;
  set postcode(String? postcode) => _$this._postcode = postcode;

  String? _shortAddress;
  String? get shortAddress => _$this._shortAddress;
  set shortAddress(String? shortAddress) => _$this._shortAddress = shortAddress;

  String? _street;
  String? get street => _$this._street;
  set street(String? street) => _$this._street = street;

  CartConsigneeShippingAddressBuilder() {
    CartConsigneeShippingAddress._defaults(this);
  }

  CartConsigneeShippingAddressBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _additionalNumber = $v.additionalNumber;
      _buildingNumber = $v.buildingNumber;
      _cityId = $v.cityId;
      _cityName = $v.cityName;
      _countryCode = $v.countryCode;
      _countryId = $v.countryId;
      _district = $v.district;
      _email = $v.email;
      _latitude = $v.latitude;
      _longitude = $v.longitude;
      _mobileNumber = $v.mobileNumber;
      _name = $v.name;
      _postcode = $v.postcode;
      _shortAddress = $v.shortAddress;
      _street = $v.street;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CartConsigneeShippingAddress other) {
    _$v = other as _$CartConsigneeShippingAddress;
  }

  @override
  void update(void Function(CartConsigneeShippingAddressBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CartConsigneeShippingAddress build() => _build();

  _$CartConsigneeShippingAddress _build() {
    final _$result =
        _$v ??
        _$CartConsigneeShippingAddress._(
          additionalNumber: additionalNumber,
          buildingNumber: buildingNumber,
          cityId: BuiltValueNullFieldError.checkNotNull(
            cityId,
            r'CartConsigneeShippingAddress',
            'cityId',
          ),
          cityName: cityName,
          countryCode: countryCode,
          countryId: BuiltValueNullFieldError.checkNotNull(
            countryId,
            r'CartConsigneeShippingAddress',
            'countryId',
          ),
          district: BuiltValueNullFieldError.checkNotNull(
            district,
            r'CartConsigneeShippingAddress',
            'district',
          ),
          email: email,
          latitude: latitude,
          longitude: longitude,
          mobileNumber: mobileNumber,
          name: name,
          postcode: postcode,
          shortAddress: shortAddress,
          street: street,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
