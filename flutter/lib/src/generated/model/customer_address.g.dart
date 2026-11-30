// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_address.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CustomerAddress extends CustomerAddress {
  @override
  final String? addressDistrict;
  @override
  final String? addressFormatted;
  @override
  final String? addressLat;
  @override
  final String? addressLng;
  @override
  final String? addressStreet;
  @override
  final AddressType? addressType;
  @override
  final CustomerModelsCity city;
  @override
  final CommonModelsCountry country;
  @override
  final int? id;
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

  factory _$CustomerAddress([void Function(CustomerAddressBuilder)? updates]) =>
      (CustomerAddressBuilder()..update(updates))._build();

  _$CustomerAddress._({
    this.addressDistrict,
    this.addressFormatted,
    this.addressLat,
    this.addressLng,
    this.addressStreet,
    this.addressType,
    required this.city,
    required this.country,
    this.id,
    this.isCustomerDefault,
    this.isDefault,
    this.meta,
    this.mobile,
    this.name,
    this.shortAddress,
  }) : super._();
  @override
  CustomerAddress rebuild(void Function(CustomerAddressBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CustomerAddressBuilder toBuilder() => CustomerAddressBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CustomerAddress &&
        addressDistrict == other.addressDistrict &&
        addressFormatted == other.addressFormatted &&
        addressLat == other.addressLat &&
        addressLng == other.addressLng &&
        addressStreet == other.addressStreet &&
        addressType == other.addressType &&
        city == other.city &&
        country == other.country &&
        id == other.id &&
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
    _$hash = $jc(_$hash, addressDistrict.hashCode);
    _$hash = $jc(_$hash, addressFormatted.hashCode);
    _$hash = $jc(_$hash, addressLat.hashCode);
    _$hash = $jc(_$hash, addressLng.hashCode);
    _$hash = $jc(_$hash, addressStreet.hashCode);
    _$hash = $jc(_$hash, addressType.hashCode);
    _$hash = $jc(_$hash, city.hashCode);
    _$hash = $jc(_$hash, country.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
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
    return (newBuiltValueToStringHelper(r'CustomerAddress')
          ..add('addressDistrict', addressDistrict)
          ..add('addressFormatted', addressFormatted)
          ..add('addressLat', addressLat)
          ..add('addressLng', addressLng)
          ..add('addressStreet', addressStreet)
          ..add('addressType', addressType)
          ..add('city', city)
          ..add('country', country)
          ..add('id', id)
          ..add('isCustomerDefault', isCustomerDefault)
          ..add('isDefault', isDefault)
          ..add('meta', meta)
          ..add('mobile', mobile)
          ..add('name', name)
          ..add('shortAddress', shortAddress))
        .toString();
  }
}

class CustomerAddressBuilder
    implements Builder<CustomerAddress, CustomerAddressBuilder> {
  _$CustomerAddress? _$v;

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

  String? _addressStreet;
  String? get addressStreet => _$this._addressStreet;
  set addressStreet(String? addressStreet) =>
      _$this._addressStreet = addressStreet;

  AddressType? _addressType;
  AddressType? get addressType => _$this._addressType;
  set addressType(AddressType? addressType) =>
      _$this._addressType = addressType;

  CustomerModelsCityBuilder? _city;
  CustomerModelsCityBuilder get city =>
      _$this._city ??= CustomerModelsCityBuilder();
  set city(CustomerModelsCityBuilder? city) => _$this._city = city;

  CommonModelsCountryBuilder? _country;
  CommonModelsCountryBuilder get country =>
      _$this._country ??= CommonModelsCountryBuilder();
  set country(CommonModelsCountryBuilder? country) => _$this._country = country;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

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

  CustomerAddressBuilder() {
    CustomerAddress._defaults(this);
  }

  CustomerAddressBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _addressDistrict = $v.addressDistrict;
      _addressFormatted = $v.addressFormatted;
      _addressLat = $v.addressLat;
      _addressLng = $v.addressLng;
      _addressStreet = $v.addressStreet;
      _addressType = $v.addressType;
      _city = $v.city.toBuilder();
      _country = $v.country.toBuilder();
      _id = $v.id;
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
  void replace(CustomerAddress other) {
    _$v = other as _$CustomerAddress;
  }

  @override
  void update(void Function(CustomerAddressBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CustomerAddress build() => _build();

  _$CustomerAddress _build() {
    _$CustomerAddress _$result;
    try {
      _$result =
          _$v ??
          _$CustomerAddress._(
            addressDistrict: addressDistrict,
            addressFormatted: addressFormatted,
            addressLat: addressLat,
            addressLng: addressLng,
            addressStreet: addressStreet,
            addressType: addressType,
            city: city.build(),
            country: country.build(),
            id: id,
            isCustomerDefault: isCustomerDefault,
            isDefault: isDefault,
            meta: meta,
            mobile: mobile,
            name: name,
            shortAddress: shortAddress,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'city';
        city.build();
        _$failedField = 'country';
        country.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'CustomerAddress',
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
