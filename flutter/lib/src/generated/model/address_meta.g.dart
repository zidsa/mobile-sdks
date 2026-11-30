// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'address_meta.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AddressMeta extends AddressMeta {
  @override
  final String? additionalNumber;
  @override
  final String? buildingNumber;
  @override
  final String? cityName;
  @override
  final String? nationalId;
  @override
  final String? postcode;

  factory _$AddressMeta([void Function(AddressMetaBuilder)? updates]) =>
      (AddressMetaBuilder()..update(updates))._build();

  _$AddressMeta._({
    this.additionalNumber,
    this.buildingNumber,
    this.cityName,
    this.nationalId,
    this.postcode,
  }) : super._();
  @override
  AddressMeta rebuild(void Function(AddressMetaBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AddressMetaBuilder toBuilder() => AddressMetaBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AddressMeta &&
        additionalNumber == other.additionalNumber &&
        buildingNumber == other.buildingNumber &&
        cityName == other.cityName &&
        nationalId == other.nationalId &&
        postcode == other.postcode;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, additionalNumber.hashCode);
    _$hash = $jc(_$hash, buildingNumber.hashCode);
    _$hash = $jc(_$hash, cityName.hashCode);
    _$hash = $jc(_$hash, nationalId.hashCode);
    _$hash = $jc(_$hash, postcode.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AddressMeta')
          ..add('additionalNumber', additionalNumber)
          ..add('buildingNumber', buildingNumber)
          ..add('cityName', cityName)
          ..add('nationalId', nationalId)
          ..add('postcode', postcode))
        .toString();
  }
}

class AddressMetaBuilder implements Builder<AddressMeta, AddressMetaBuilder> {
  _$AddressMeta? _$v;

  String? _additionalNumber;
  String? get additionalNumber => _$this._additionalNumber;
  set additionalNumber(String? additionalNumber) =>
      _$this._additionalNumber = additionalNumber;

  String? _buildingNumber;
  String? get buildingNumber => _$this._buildingNumber;
  set buildingNumber(String? buildingNumber) =>
      _$this._buildingNumber = buildingNumber;

  String? _cityName;
  String? get cityName => _$this._cityName;
  set cityName(String? cityName) => _$this._cityName = cityName;

  String? _nationalId;
  String? get nationalId => _$this._nationalId;
  set nationalId(String? nationalId) => _$this._nationalId = nationalId;

  String? _postcode;
  String? get postcode => _$this._postcode;
  set postcode(String? postcode) => _$this._postcode = postcode;

  AddressMetaBuilder() {
    AddressMeta._defaults(this);
  }

  AddressMetaBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _additionalNumber = $v.additionalNumber;
      _buildingNumber = $v.buildingNumber;
      _cityName = $v.cityName;
      _nationalId = $v.nationalId;
      _postcode = $v.postcode;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AddressMeta other) {
    _$v = other as _$AddressMeta;
  }

  @override
  void update(void Function(AddressMetaBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AddressMeta build() => _build();

  _$AddressMeta _build() {
    final _$result =
        _$v ??
        _$AddressMeta._(
          additionalNumber: additionalNumber,
          buildingNumber: buildingNumber,
          cityName: cityName,
          nationalId: nationalId,
          postcode: postcode,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
