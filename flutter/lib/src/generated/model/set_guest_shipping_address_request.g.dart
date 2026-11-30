// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'set_guest_shipping_address_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SetGuestShippingAddressRequest extends SetGuestShippingAddressRequest {
  @override
  final String? additionalNumber;
  @override
  final int addressCityId;
  @override
  final int addressCountryId;
  @override
  final String addressDistrict;
  @override
  final String? addressLat;
  @override
  final String? addressLng;
  @override
  final String? addressStreet;
  @override
  final String? buildingNumber;
  @override
  final String? cityName;
  @override
  final String? countryCode;
  @override
  final String? email;
  @override
  final String? mobileNumber;
  @override
  final String? name;
  @override
  final String? postcode;
  @override
  final String? shortAddress;

  factory _$SetGuestShippingAddressRequest([
    void Function(SetGuestShippingAddressRequestBuilder)? updates,
  ]) => (SetGuestShippingAddressRequestBuilder()..update(updates))._build();

  _$SetGuestShippingAddressRequest._({
    this.additionalNumber,
    required this.addressCityId,
    required this.addressCountryId,
    required this.addressDistrict,
    this.addressLat,
    this.addressLng,
    this.addressStreet,
    this.buildingNumber,
    this.cityName,
    this.countryCode,
    this.email,
    this.mobileNumber,
    this.name,
    this.postcode,
    this.shortAddress,
  }) : super._();
  @override
  SetGuestShippingAddressRequest rebuild(
    void Function(SetGuestShippingAddressRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  SetGuestShippingAddressRequestBuilder toBuilder() =>
      SetGuestShippingAddressRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SetGuestShippingAddressRequest &&
        additionalNumber == other.additionalNumber &&
        addressCityId == other.addressCityId &&
        addressCountryId == other.addressCountryId &&
        addressDistrict == other.addressDistrict &&
        addressLat == other.addressLat &&
        addressLng == other.addressLng &&
        addressStreet == other.addressStreet &&
        buildingNumber == other.buildingNumber &&
        cityName == other.cityName &&
        countryCode == other.countryCode &&
        email == other.email &&
        mobileNumber == other.mobileNumber &&
        name == other.name &&
        postcode == other.postcode &&
        shortAddress == other.shortAddress;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, additionalNumber.hashCode);
    _$hash = $jc(_$hash, addressCityId.hashCode);
    _$hash = $jc(_$hash, addressCountryId.hashCode);
    _$hash = $jc(_$hash, addressDistrict.hashCode);
    _$hash = $jc(_$hash, addressLat.hashCode);
    _$hash = $jc(_$hash, addressLng.hashCode);
    _$hash = $jc(_$hash, addressStreet.hashCode);
    _$hash = $jc(_$hash, buildingNumber.hashCode);
    _$hash = $jc(_$hash, cityName.hashCode);
    _$hash = $jc(_$hash, countryCode.hashCode);
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, mobileNumber.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, postcode.hashCode);
    _$hash = $jc(_$hash, shortAddress.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SetGuestShippingAddressRequest')
          ..add('additionalNumber', additionalNumber)
          ..add('addressCityId', addressCityId)
          ..add('addressCountryId', addressCountryId)
          ..add('addressDistrict', addressDistrict)
          ..add('addressLat', addressLat)
          ..add('addressLng', addressLng)
          ..add('addressStreet', addressStreet)
          ..add('buildingNumber', buildingNumber)
          ..add('cityName', cityName)
          ..add('countryCode', countryCode)
          ..add('email', email)
          ..add('mobileNumber', mobileNumber)
          ..add('name', name)
          ..add('postcode', postcode)
          ..add('shortAddress', shortAddress))
        .toString();
  }
}

class SetGuestShippingAddressRequestBuilder
    implements
        Builder<
          SetGuestShippingAddressRequest,
          SetGuestShippingAddressRequestBuilder
        > {
  _$SetGuestShippingAddressRequest? _$v;

  String? _additionalNumber;
  String? get additionalNumber => _$this._additionalNumber;
  set additionalNumber(String? additionalNumber) =>
      _$this._additionalNumber = additionalNumber;

  int? _addressCityId;
  int? get addressCityId => _$this._addressCityId;
  set addressCityId(int? addressCityId) =>
      _$this._addressCityId = addressCityId;

  int? _addressCountryId;
  int? get addressCountryId => _$this._addressCountryId;
  set addressCountryId(int? addressCountryId) =>
      _$this._addressCountryId = addressCountryId;

  String? _addressDistrict;
  String? get addressDistrict => _$this._addressDistrict;
  set addressDistrict(String? addressDistrict) =>
      _$this._addressDistrict = addressDistrict;

  String? _addressLat;
  String? get addressLat => _$this._addressLat;
  set addressLat(String? addressLat) => _$this._addressLat = addressLat;

  String? _addressLng;
  String? get addressLng => _$this._addressLng;
  set addressLng(String? addressLng) => _$this._addressLng = addressLng;

  String? _addressStreet;
  String? get addressStreet => _$this._addressStreet;
  set addressStreet(String? addressStreet) =>
      _$this._addressStreet = addressStreet;

  String? _buildingNumber;
  String? get buildingNumber => _$this._buildingNumber;
  set buildingNumber(String? buildingNumber) =>
      _$this._buildingNumber = buildingNumber;

  String? _cityName;
  String? get cityName => _$this._cityName;
  set cityName(String? cityName) => _$this._cityName = cityName;

  String? _countryCode;
  String? get countryCode => _$this._countryCode;
  set countryCode(String? countryCode) => _$this._countryCode = countryCode;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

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

  SetGuestShippingAddressRequestBuilder() {
    SetGuestShippingAddressRequest._defaults(this);
  }

  SetGuestShippingAddressRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _additionalNumber = $v.additionalNumber;
      _addressCityId = $v.addressCityId;
      _addressCountryId = $v.addressCountryId;
      _addressDistrict = $v.addressDistrict;
      _addressLat = $v.addressLat;
      _addressLng = $v.addressLng;
      _addressStreet = $v.addressStreet;
      _buildingNumber = $v.buildingNumber;
      _cityName = $v.cityName;
      _countryCode = $v.countryCode;
      _email = $v.email;
      _mobileNumber = $v.mobileNumber;
      _name = $v.name;
      _postcode = $v.postcode;
      _shortAddress = $v.shortAddress;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SetGuestShippingAddressRequest other) {
    _$v = other as _$SetGuestShippingAddressRequest;
  }

  @override
  void update(void Function(SetGuestShippingAddressRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SetGuestShippingAddressRequest build() => _build();

  _$SetGuestShippingAddressRequest _build() {
    final _$result =
        _$v ??
        _$SetGuestShippingAddressRequest._(
          additionalNumber: additionalNumber,
          addressCityId: BuiltValueNullFieldError.checkNotNull(
            addressCityId,
            r'SetGuestShippingAddressRequest',
            'addressCityId',
          ),
          addressCountryId: BuiltValueNullFieldError.checkNotNull(
            addressCountryId,
            r'SetGuestShippingAddressRequest',
            'addressCountryId',
          ),
          addressDistrict: BuiltValueNullFieldError.checkNotNull(
            addressDistrict,
            r'SetGuestShippingAddressRequest',
            'addressDistrict',
          ),
          addressLat: addressLat,
          addressLng: addressLng,
          addressStreet: addressStreet,
          buildingNumber: buildingNumber,
          cityName: cityName,
          countryCode: countryCode,
          email: email,
          mobileNumber: mobileNumber,
          name: name,
          postcode: postcode,
          shortAddress: shortAddress,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
