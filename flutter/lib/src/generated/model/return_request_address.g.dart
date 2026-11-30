// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'return_request_address.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ReturnRequestAddress extends ReturnRequestAddress {
  @override
  final String? address1;
  @override
  final String? address2;
  @override
  final int cityId;
  @override
  final String cityName;
  @override
  final BuiltMap<String, String> cityNames;
  @override
  final int countryId;

  factory _$ReturnRequestAddress([
    void Function(ReturnRequestAddressBuilder)? updates,
  ]) => (ReturnRequestAddressBuilder()..update(updates))._build();

  _$ReturnRequestAddress._({
    this.address1,
    this.address2,
    required this.cityId,
    required this.cityName,
    required this.cityNames,
    required this.countryId,
  }) : super._();
  @override
  ReturnRequestAddress rebuild(
    void Function(ReturnRequestAddressBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ReturnRequestAddressBuilder toBuilder() =>
      ReturnRequestAddressBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ReturnRequestAddress &&
        address1 == other.address1 &&
        address2 == other.address2 &&
        cityId == other.cityId &&
        cityName == other.cityName &&
        cityNames == other.cityNames &&
        countryId == other.countryId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, address1.hashCode);
    _$hash = $jc(_$hash, address2.hashCode);
    _$hash = $jc(_$hash, cityId.hashCode);
    _$hash = $jc(_$hash, cityName.hashCode);
    _$hash = $jc(_$hash, cityNames.hashCode);
    _$hash = $jc(_$hash, countryId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ReturnRequestAddress')
          ..add('address1', address1)
          ..add('address2', address2)
          ..add('cityId', cityId)
          ..add('cityName', cityName)
          ..add('cityNames', cityNames)
          ..add('countryId', countryId))
        .toString();
  }
}

class ReturnRequestAddressBuilder
    implements Builder<ReturnRequestAddress, ReturnRequestAddressBuilder> {
  _$ReturnRequestAddress? _$v;

  String? _address1;
  String? get address1 => _$this._address1;
  set address1(String? address1) => _$this._address1 = address1;

  String? _address2;
  String? get address2 => _$this._address2;
  set address2(String? address2) => _$this._address2 = address2;

  int? _cityId;
  int? get cityId => _$this._cityId;
  set cityId(int? cityId) => _$this._cityId = cityId;

  String? _cityName;
  String? get cityName => _$this._cityName;
  set cityName(String? cityName) => _$this._cityName = cityName;

  MapBuilder<String, String>? _cityNames;
  MapBuilder<String, String> get cityNames =>
      _$this._cityNames ??= MapBuilder<String, String>();
  set cityNames(MapBuilder<String, String>? cityNames) =>
      _$this._cityNames = cityNames;

  int? _countryId;
  int? get countryId => _$this._countryId;
  set countryId(int? countryId) => _$this._countryId = countryId;

  ReturnRequestAddressBuilder() {
    ReturnRequestAddress._defaults(this);
  }

  ReturnRequestAddressBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _address1 = $v.address1;
      _address2 = $v.address2;
      _cityId = $v.cityId;
      _cityName = $v.cityName;
      _cityNames = $v.cityNames.toBuilder();
      _countryId = $v.countryId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ReturnRequestAddress other) {
    _$v = other as _$ReturnRequestAddress;
  }

  @override
  void update(void Function(ReturnRequestAddressBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ReturnRequestAddress build() => _build();

  _$ReturnRequestAddress _build() {
    _$ReturnRequestAddress _$result;
    try {
      _$result =
          _$v ??
          _$ReturnRequestAddress._(
            address1: address1,
            address2: address2,
            cityId: BuiltValueNullFieldError.checkNotNull(
              cityId,
              r'ReturnRequestAddress',
              'cityId',
            ),
            cityName: BuiltValueNullFieldError.checkNotNull(
              cityName,
              r'ReturnRequestAddress',
              'cityName',
            ),
            cityNames: cityNames.build(),
            countryId: BuiltValueNullFieldError.checkNotNull(
              countryId,
              r'ReturnRequestAddress',
              'countryId',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'cityNames';
        cityNames.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ReturnRequestAddress',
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
