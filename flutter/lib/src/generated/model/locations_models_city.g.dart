// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'locations_models_city.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$LocationsModelsCity extends LocationsModelsCity {
  @override
  final String? arName;
  @override
  final String? countryCode;
  @override
  final String? enName;
  @override
  final int id;
  @override
  final String? name;
  @override
  final int? nationalId;

  factory _$LocationsModelsCity([
    void Function(LocationsModelsCityBuilder)? updates,
  ]) => (LocationsModelsCityBuilder()..update(updates))._build();

  _$LocationsModelsCity._({
    this.arName,
    this.countryCode,
    this.enName,
    required this.id,
    this.name,
    this.nationalId,
  }) : super._();
  @override
  LocationsModelsCity rebuild(
    void Function(LocationsModelsCityBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  LocationsModelsCityBuilder toBuilder() =>
      LocationsModelsCityBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is LocationsModelsCity &&
        arName == other.arName &&
        countryCode == other.countryCode &&
        enName == other.enName &&
        id == other.id &&
        name == other.name &&
        nationalId == other.nationalId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, arName.hashCode);
    _$hash = $jc(_$hash, countryCode.hashCode);
    _$hash = $jc(_$hash, enName.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, nationalId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'LocationsModelsCity')
          ..add('arName', arName)
          ..add('countryCode', countryCode)
          ..add('enName', enName)
          ..add('id', id)
          ..add('name', name)
          ..add('nationalId', nationalId))
        .toString();
  }
}

class LocationsModelsCityBuilder
    implements Builder<LocationsModelsCity, LocationsModelsCityBuilder> {
  _$LocationsModelsCity? _$v;

  String? _arName;
  String? get arName => _$this._arName;
  set arName(String? arName) => _$this._arName = arName;

  String? _countryCode;
  String? get countryCode => _$this._countryCode;
  set countryCode(String? countryCode) => _$this._countryCode = countryCode;

  String? _enName;
  String? get enName => _$this._enName;
  set enName(String? enName) => _$this._enName = enName;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  int? _nationalId;
  int? get nationalId => _$this._nationalId;
  set nationalId(int? nationalId) => _$this._nationalId = nationalId;

  LocationsModelsCityBuilder() {
    LocationsModelsCity._defaults(this);
  }

  LocationsModelsCityBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _arName = $v.arName;
      _countryCode = $v.countryCode;
      _enName = $v.enName;
      _id = $v.id;
      _name = $v.name;
      _nationalId = $v.nationalId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(LocationsModelsCity other) {
    _$v = other as _$LocationsModelsCity;
  }

  @override
  void update(void Function(LocationsModelsCityBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  LocationsModelsCity build() => _build();

  _$LocationsModelsCity _build() {
    final _$result =
        _$v ??
        _$LocationsModelsCity._(
          arName: arName,
          countryCode: countryCode,
          enName: enName,
          id: BuiltValueNullFieldError.checkNotNull(
            id,
            r'LocationsModelsCity',
            'id',
          ),
          name: name,
          nationalId: nationalId,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
