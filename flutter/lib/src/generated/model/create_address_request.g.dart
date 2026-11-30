// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_address_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CreateAddressRequest extends CreateAddressRequest {
  @override
  final int addressCityId;
  @override
  final int addressCountryId;
  @override
  final String addressDistrict;
  @override
  final String? addressFormatted;
  @override
  final String? addressLat;
  @override
  final String? addressLng;
  @override
  final String? addressName;
  @override
  final String? addressStreet;
  @override
  final AddressType? addressType;
  @override
  final bool? isCustomerDefault;
  @override
  final bool? isDefault;
  @override
  final JsonObject? meta;
  @override
  final String? mobile;
  @override
  final String? name;
  @override
  final String? shortAddress;

  factory _$CreateAddressRequest([
    void Function(CreateAddressRequestBuilder)? updates,
  ]) => (CreateAddressRequestBuilder()..update(updates))._build();

  _$CreateAddressRequest._({
    required this.addressCityId,
    required this.addressCountryId,
    required this.addressDistrict,
    this.addressFormatted,
    this.addressLat,
    this.addressLng,
    this.addressName,
    this.addressStreet,
    this.addressType,
    this.isCustomerDefault,
    this.isDefault,
    this.meta,
    this.mobile,
    this.name,
    this.shortAddress,
  }) : super._();
  @override
  CreateAddressRequest rebuild(
    void Function(CreateAddressRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  CreateAddressRequestBuilder toBuilder() =>
      CreateAddressRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CreateAddressRequest &&
        addressCityId == other.addressCityId &&
        addressCountryId == other.addressCountryId &&
        addressDistrict == other.addressDistrict &&
        addressFormatted == other.addressFormatted &&
        addressLat == other.addressLat &&
        addressLng == other.addressLng &&
        addressName == other.addressName &&
        addressStreet == other.addressStreet &&
        addressType == other.addressType &&
        isCustomerDefault == other.isCustomerDefault &&
        isDefault == other.isDefault &&
        meta == other.meta &&
        mobile == other.mobile &&
        name == other.name &&
        shortAddress == other.shortAddress;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, addressCityId.hashCode);
    _$hash = $jc(_$hash, addressCountryId.hashCode);
    _$hash = $jc(_$hash, addressDistrict.hashCode);
    _$hash = $jc(_$hash, addressFormatted.hashCode);
    _$hash = $jc(_$hash, addressLat.hashCode);
    _$hash = $jc(_$hash, addressLng.hashCode);
    _$hash = $jc(_$hash, addressName.hashCode);
    _$hash = $jc(_$hash, addressStreet.hashCode);
    _$hash = $jc(_$hash, addressType.hashCode);
    _$hash = $jc(_$hash, isCustomerDefault.hashCode);
    _$hash = $jc(_$hash, isDefault.hashCode);
    _$hash = $jc(_$hash, meta.hashCode);
    _$hash = $jc(_$hash, mobile.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, shortAddress.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CreateAddressRequest')
          ..add('addressCityId', addressCityId)
          ..add('addressCountryId', addressCountryId)
          ..add('addressDistrict', addressDistrict)
          ..add('addressFormatted', addressFormatted)
          ..add('addressLat', addressLat)
          ..add('addressLng', addressLng)
          ..add('addressName', addressName)
          ..add('addressStreet', addressStreet)
          ..add('addressType', addressType)
          ..add('isCustomerDefault', isCustomerDefault)
          ..add('isDefault', isDefault)
          ..add('meta', meta)
          ..add('mobile', mobile)
          ..add('name', name)
          ..add('shortAddress', shortAddress))
        .toString();
  }
}

class CreateAddressRequestBuilder
    implements Builder<CreateAddressRequest, CreateAddressRequestBuilder> {
  _$CreateAddressRequest? _$v;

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

  String? _addressFormatted;
  String? get addressFormatted => _$this._addressFormatted;
  set addressFormatted(String? addressFormatted) =>
      _$this._addressFormatted = addressFormatted;

  String? _addressLat;
  String? get addressLat => _$this._addressLat;
  set addressLat(String? addressLat) => _$this._addressLat = addressLat;

  String? _addressLng;
  String? get addressLng => _$this._addressLng;
  set addressLng(String? addressLng) => _$this._addressLng = addressLng;

  String? _addressName;
  String? get addressName => _$this._addressName;
  set addressName(String? addressName) => _$this._addressName = addressName;

  String? _addressStreet;
  String? get addressStreet => _$this._addressStreet;
  set addressStreet(String? addressStreet) =>
      _$this._addressStreet = addressStreet;

  AddressType? _addressType;
  AddressType? get addressType => _$this._addressType;
  set addressType(AddressType? addressType) =>
      _$this._addressType = addressType;

  bool? _isCustomerDefault;
  bool? get isCustomerDefault => _$this._isCustomerDefault;
  set isCustomerDefault(bool? isCustomerDefault) =>
      _$this._isCustomerDefault = isCustomerDefault;

  bool? _isDefault;
  bool? get isDefault => _$this._isDefault;
  set isDefault(bool? isDefault) => _$this._isDefault = isDefault;

  JsonObject? _meta;
  JsonObject? get meta => _$this._meta;
  set meta(JsonObject? meta) => _$this._meta = meta;

  String? _mobile;
  String? get mobile => _$this._mobile;
  set mobile(String? mobile) => _$this._mobile = mobile;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _shortAddress;
  String? get shortAddress => _$this._shortAddress;
  set shortAddress(String? shortAddress) => _$this._shortAddress = shortAddress;

  CreateAddressRequestBuilder() {
    CreateAddressRequest._defaults(this);
  }

  CreateAddressRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _addressCityId = $v.addressCityId;
      _addressCountryId = $v.addressCountryId;
      _addressDistrict = $v.addressDistrict;
      _addressFormatted = $v.addressFormatted;
      _addressLat = $v.addressLat;
      _addressLng = $v.addressLng;
      _addressName = $v.addressName;
      _addressStreet = $v.addressStreet;
      _addressType = $v.addressType;
      _isCustomerDefault = $v.isCustomerDefault;
      _isDefault = $v.isDefault;
      _meta = $v.meta;
      _mobile = $v.mobile;
      _name = $v.name;
      _shortAddress = $v.shortAddress;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CreateAddressRequest other) {
    _$v = other as _$CreateAddressRequest;
  }

  @override
  void update(void Function(CreateAddressRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CreateAddressRequest build() => _build();

  _$CreateAddressRequest _build() {
    final _$result =
        _$v ??
        _$CreateAddressRequest._(
          addressCityId: BuiltValueNullFieldError.checkNotNull(
            addressCityId,
            r'CreateAddressRequest',
            'addressCityId',
          ),
          addressCountryId: BuiltValueNullFieldError.checkNotNull(
            addressCountryId,
            r'CreateAddressRequest',
            'addressCountryId',
          ),
          addressDistrict: BuiltValueNullFieldError.checkNotNull(
            addressDistrict,
            r'CreateAddressRequest',
            'addressDistrict',
          ),
          addressFormatted: addressFormatted,
          addressLat: addressLat,
          addressLng: addressLng,
          addressName: addressName,
          addressStreet: addressStreet,
          addressType: addressType,
          isCustomerDefault: isCustomerDefault,
          isDefault: isDefault,
          meta: meta,
          mobile: mobile,
          name: name,
          shortAddress: shortAddress,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
