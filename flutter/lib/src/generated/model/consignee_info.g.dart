// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'consignee_info.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ConsigneeInfo extends ConsigneeInfo {
  @override
  final String? additionalNumber;
  @override
  final String? buildingNumber;
  @override
  final int cityId;
  @override
  final String? cityName;
  @override
  final String countryCode;
  @override
  final int countryId;
  @override
  final String? district;
  @override
  final String email;
  @override
  final bool? isNotifiable;
  @override
  final String? lat;
  @override
  final String? lng;
  @override
  final String mobile;
  @override
  final String name;
  @override
  final String? postcode;
  @override
  final bool? requiresRecipientAddress;
  @override
  final String? shortAddress;
  @override
  final String? street;

  factory _$ConsigneeInfo([void Function(ConsigneeInfoBuilder)? updates]) =>
      (ConsigneeInfoBuilder()..update(updates))._build();

  _$ConsigneeInfo._({
    this.additionalNumber,
    this.buildingNumber,
    required this.cityId,
    this.cityName,
    required this.countryCode,
    required this.countryId,
    this.district,
    required this.email,
    this.isNotifiable,
    this.lat,
    this.lng,
    required this.mobile,
    required this.name,
    this.postcode,
    this.requiresRecipientAddress,
    this.shortAddress,
    this.street,
  }) : super._();
  @override
  ConsigneeInfo rebuild(void Function(ConsigneeInfoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ConsigneeInfoBuilder toBuilder() => ConsigneeInfoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ConsigneeInfo &&
        additionalNumber == other.additionalNumber &&
        buildingNumber == other.buildingNumber &&
        cityId == other.cityId &&
        cityName == other.cityName &&
        countryCode == other.countryCode &&
        countryId == other.countryId &&
        district == other.district &&
        email == other.email &&
        isNotifiable == other.isNotifiable &&
        lat == other.lat &&
        lng == other.lng &&
        mobile == other.mobile &&
        name == other.name &&
        postcode == other.postcode &&
        requiresRecipientAddress == other.requiresRecipientAddress &&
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
    _$hash = $jc(_$hash, isNotifiable.hashCode);
    _$hash = $jc(_$hash, lat.hashCode);
    _$hash = $jc(_$hash, lng.hashCode);
    _$hash = $jc(_$hash, mobile.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, postcode.hashCode);
    _$hash = $jc(_$hash, requiresRecipientAddress.hashCode);
    _$hash = $jc(_$hash, shortAddress.hashCode);
    _$hash = $jc(_$hash, street.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ConsigneeInfo')
          ..add('additionalNumber', additionalNumber)
          ..add('buildingNumber', buildingNumber)
          ..add('cityId', cityId)
          ..add('cityName', cityName)
          ..add('countryCode', countryCode)
          ..add('countryId', countryId)
          ..add('district', district)
          ..add('email', email)
          ..add('isNotifiable', isNotifiable)
          ..add('lat', lat)
          ..add('lng', lng)
          ..add('mobile', mobile)
          ..add('name', name)
          ..add('postcode', postcode)
          ..add('requiresRecipientAddress', requiresRecipientAddress)
          ..add('shortAddress', shortAddress)
          ..add('street', street))
        .toString();
  }
}

class ConsigneeInfoBuilder
    implements Builder<ConsigneeInfo, ConsigneeInfoBuilder> {
  _$ConsigneeInfo? _$v;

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

  bool? _isNotifiable;
  bool? get isNotifiable => _$this._isNotifiable;
  set isNotifiable(bool? isNotifiable) => _$this._isNotifiable = isNotifiable;

  String? _lat;
  String? get lat => _$this._lat;
  set lat(String? lat) => _$this._lat = lat;

  String? _lng;
  String? get lng => _$this._lng;
  set lng(String? lng) => _$this._lng = lng;

  String? _mobile;
  String? get mobile => _$this._mobile;
  set mobile(String? mobile) => _$this._mobile = mobile;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _postcode;
  String? get postcode => _$this._postcode;
  set postcode(String? postcode) => _$this._postcode = postcode;

  bool? _requiresRecipientAddress;
  bool? get requiresRecipientAddress => _$this._requiresRecipientAddress;
  set requiresRecipientAddress(bool? requiresRecipientAddress) =>
      _$this._requiresRecipientAddress = requiresRecipientAddress;

  String? _shortAddress;
  String? get shortAddress => _$this._shortAddress;
  set shortAddress(String? shortAddress) => _$this._shortAddress = shortAddress;

  String? _street;
  String? get street => _$this._street;
  set street(String? street) => _$this._street = street;

  ConsigneeInfoBuilder() {
    ConsigneeInfo._defaults(this);
  }

  ConsigneeInfoBuilder get _$this {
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
      _isNotifiable = $v.isNotifiable;
      _lat = $v.lat;
      _lng = $v.lng;
      _mobile = $v.mobile;
      _name = $v.name;
      _postcode = $v.postcode;
      _requiresRecipientAddress = $v.requiresRecipientAddress;
      _shortAddress = $v.shortAddress;
      _street = $v.street;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ConsigneeInfo other) {
    _$v = other as _$ConsigneeInfo;
  }

  @override
  void update(void Function(ConsigneeInfoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ConsigneeInfo build() => _build();

  _$ConsigneeInfo _build() {
    final _$result =
        _$v ??
        _$ConsigneeInfo._(
          additionalNumber: additionalNumber,
          buildingNumber: buildingNumber,
          cityId: BuiltValueNullFieldError.checkNotNull(
            cityId,
            r'ConsigneeInfo',
            'cityId',
          ),
          cityName: cityName,
          countryCode: BuiltValueNullFieldError.checkNotNull(
            countryCode,
            r'ConsigneeInfo',
            'countryCode',
          ),
          countryId: BuiltValueNullFieldError.checkNotNull(
            countryId,
            r'ConsigneeInfo',
            'countryId',
          ),
          district: district,
          email: BuiltValueNullFieldError.checkNotNull(
            email,
            r'ConsigneeInfo',
            'email',
          ),
          isNotifiable: isNotifiable,
          lat: lat,
          lng: lng,
          mobile: BuiltValueNullFieldError.checkNotNull(
            mobile,
            r'ConsigneeInfo',
            'mobile',
          ),
          name: BuiltValueNullFieldError.checkNotNull(
            name,
            r'ConsigneeInfo',
            'name',
          ),
          postcode: postcode,
          requiresRecipientAddress: requiresRecipientAddress,
          shortAddress: shortAddress,
          street: street,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
