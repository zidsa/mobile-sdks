// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'consignee_address.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ConsigneeAddress extends ConsigneeAddress {
  @override
  final String addressDistrict;
  @override
  final String addressFormatted;
  @override
  final String addressLat;
  @override
  final String addressLng;
  @override
  final String addressStreet;
  @override
  final CheckoutModelsCity city;
  @override
  final CommonModelsCountry country;
  @override
  final String email;
  @override
  final int? id;
  @override
  final bool isGiftAddress;
  @override
  final JsonObject? meta;
  @override
  final String mobile;
  @override
  final String name;
  @override
  final String? shortAddress;

  factory _$ConsigneeAddress([
    void Function(ConsigneeAddressBuilder)? updates,
  ]) => (ConsigneeAddressBuilder()..update(updates))._build();

  _$ConsigneeAddress._({
    required this.addressDistrict,
    required this.addressFormatted,
    required this.addressLat,
    required this.addressLng,
    required this.addressStreet,
    required this.city,
    required this.country,
    required this.email,
    this.id,
    required this.isGiftAddress,
    this.meta,
    required this.mobile,
    required this.name,
    this.shortAddress,
  }) : super._();
  @override
  ConsigneeAddress rebuild(void Function(ConsigneeAddressBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ConsigneeAddressBuilder toBuilder() =>
      ConsigneeAddressBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ConsigneeAddress &&
        addressDistrict == other.addressDistrict &&
        addressFormatted == other.addressFormatted &&
        addressLat == other.addressLat &&
        addressLng == other.addressLng &&
        addressStreet == other.addressStreet &&
        city == other.city &&
        country == other.country &&
        email == other.email &&
        id == other.id &&
        isGiftAddress == other.isGiftAddress &&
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
    _$hash = $jc(_$hash, city.hashCode);
    _$hash = $jc(_$hash, country.hashCode);
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, isGiftAddress.hashCode);
    _$hash = $jc(_$hash, meta.hashCode);
    _$hash = $jc(_$hash, mobile.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, shortAddress.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ConsigneeAddress')
          ..add('addressDistrict', addressDistrict)
          ..add('addressFormatted', addressFormatted)
          ..add('addressLat', addressLat)
          ..add('addressLng', addressLng)
          ..add('addressStreet', addressStreet)
          ..add('city', city)
          ..add('country', country)
          ..add('email', email)
          ..add('id', id)
          ..add('isGiftAddress', isGiftAddress)
          ..add('meta', meta)
          ..add('mobile', mobile)
          ..add('name', name)
          ..add('shortAddress', shortAddress))
        .toString();
  }
}

class ConsigneeAddressBuilder
    implements Builder<ConsigneeAddress, ConsigneeAddressBuilder> {
  _$ConsigneeAddress? _$v;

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

  CheckoutModelsCityBuilder? _city;
  CheckoutModelsCityBuilder get city =>
      _$this._city ??= CheckoutModelsCityBuilder();
  set city(CheckoutModelsCityBuilder? city) => _$this._city = city;

  CommonModelsCountryBuilder? _country;
  CommonModelsCountryBuilder get country =>
      _$this._country ??= CommonModelsCountryBuilder();
  set country(CommonModelsCountryBuilder? country) => _$this._country = country;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  bool? _isGiftAddress;
  bool? get isGiftAddress => _$this._isGiftAddress;
  set isGiftAddress(bool? isGiftAddress) =>
      _$this._isGiftAddress = isGiftAddress;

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

  ConsigneeAddressBuilder() {
    ConsigneeAddress._defaults(this);
  }

  ConsigneeAddressBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _addressDistrict = $v.addressDistrict;
      _addressFormatted = $v.addressFormatted;
      _addressLat = $v.addressLat;
      _addressLng = $v.addressLng;
      _addressStreet = $v.addressStreet;
      _city = $v.city.toBuilder();
      _country = $v.country.toBuilder();
      _email = $v.email;
      _id = $v.id;
      _isGiftAddress = $v.isGiftAddress;
      _meta = $v.meta;
      _mobile = $v.mobile;
      _name = $v.name;
      _shortAddress = $v.shortAddress;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ConsigneeAddress other) {
    _$v = other as _$ConsigneeAddress;
  }

  @override
  void update(void Function(ConsigneeAddressBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ConsigneeAddress build() => _build();

  _$ConsigneeAddress _build() {
    _$ConsigneeAddress _$result;
    try {
      _$result =
          _$v ??
          _$ConsigneeAddress._(
            addressDistrict: BuiltValueNullFieldError.checkNotNull(
              addressDistrict,
              r'ConsigneeAddress',
              'addressDistrict',
            ),
            addressFormatted: BuiltValueNullFieldError.checkNotNull(
              addressFormatted,
              r'ConsigneeAddress',
              'addressFormatted',
            ),
            addressLat: BuiltValueNullFieldError.checkNotNull(
              addressLat,
              r'ConsigneeAddress',
              'addressLat',
            ),
            addressLng: BuiltValueNullFieldError.checkNotNull(
              addressLng,
              r'ConsigneeAddress',
              'addressLng',
            ),
            addressStreet: BuiltValueNullFieldError.checkNotNull(
              addressStreet,
              r'ConsigneeAddress',
              'addressStreet',
            ),
            city: city.build(),
            country: country.build(),
            email: BuiltValueNullFieldError.checkNotNull(
              email,
              r'ConsigneeAddress',
              'email',
            ),
            id: id,
            isGiftAddress: BuiltValueNullFieldError.checkNotNull(
              isGiftAddress,
              r'ConsigneeAddress',
              'isGiftAddress',
            ),
            meta: meta,
            mobile: BuiltValueNullFieldError.checkNotNull(
              mobile,
              r'ConsigneeAddress',
              'mobile',
            ),
            name: BuiltValueNullFieldError.checkNotNull(
              name,
              r'ConsigneeAddress',
              'name',
            ),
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
          r'ConsigneeAddress',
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
