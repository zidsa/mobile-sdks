// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'locations_models_country.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$LocationsModelsCountry extends LocationsModelsCountry {
  @override
  final BuiltList<LocationsModelsCity>? cities;
  @override
  final String code;
  @override
  final String? countryCode;
  @override
  final String? flagIcon;
  @override
  final CountryFlags flags;
  @override
  final int id;
  @override
  final String name;

  factory _$LocationsModelsCountry([
    void Function(LocationsModelsCountryBuilder)? updates,
  ]) => (LocationsModelsCountryBuilder()..update(updates))._build();

  _$LocationsModelsCountry._({
    this.cities,
    required this.code,
    this.countryCode,
    this.flagIcon,
    required this.flags,
    required this.id,
    required this.name,
  }) : super._();
  @override
  LocationsModelsCountry rebuild(
    void Function(LocationsModelsCountryBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  LocationsModelsCountryBuilder toBuilder() =>
      LocationsModelsCountryBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is LocationsModelsCountry &&
        cities == other.cities &&
        code == other.code &&
        countryCode == other.countryCode &&
        flagIcon == other.flagIcon &&
        flags == other.flags &&
        id == other.id &&
        name == other.name;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, cities.hashCode);
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, countryCode.hashCode);
    _$hash = $jc(_$hash, flagIcon.hashCode);
    _$hash = $jc(_$hash, flags.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'LocationsModelsCountry')
          ..add('cities', cities)
          ..add('code', code)
          ..add('countryCode', countryCode)
          ..add('flagIcon', flagIcon)
          ..add('flags', flags)
          ..add('id', id)
          ..add('name', name))
        .toString();
  }
}

class LocationsModelsCountryBuilder
    implements Builder<LocationsModelsCountry, LocationsModelsCountryBuilder> {
  _$LocationsModelsCountry? _$v;

  ListBuilder<LocationsModelsCity>? _cities;
  ListBuilder<LocationsModelsCity> get cities =>
      _$this._cities ??= ListBuilder<LocationsModelsCity>();
  set cities(ListBuilder<LocationsModelsCity>? cities) =>
      _$this._cities = cities;

  String? _code;
  String? get code => _$this._code;
  set code(String? code) => _$this._code = code;

  String? _countryCode;
  String? get countryCode => _$this._countryCode;
  set countryCode(String? countryCode) => _$this._countryCode = countryCode;

  String? _flagIcon;
  String? get flagIcon => _$this._flagIcon;
  set flagIcon(String? flagIcon) => _$this._flagIcon = flagIcon;

  CountryFlagsBuilder? _flags;
  CountryFlagsBuilder get flags => _$this._flags ??= CountryFlagsBuilder();
  set flags(CountryFlagsBuilder? flags) => _$this._flags = flags;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  LocationsModelsCountryBuilder() {
    LocationsModelsCountry._defaults(this);
  }

  LocationsModelsCountryBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _cities = $v.cities?.toBuilder();
      _code = $v.code;
      _countryCode = $v.countryCode;
      _flagIcon = $v.flagIcon;
      _flags = $v.flags.toBuilder();
      _id = $v.id;
      _name = $v.name;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(LocationsModelsCountry other) {
    _$v = other as _$LocationsModelsCountry;
  }

  @override
  void update(void Function(LocationsModelsCountryBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  LocationsModelsCountry build() => _build();

  _$LocationsModelsCountry _build() {
    _$LocationsModelsCountry _$result;
    try {
      _$result =
          _$v ??
          _$LocationsModelsCountry._(
            cities: _cities?.build(),
            code: BuiltValueNullFieldError.checkNotNull(
              code,
              r'LocationsModelsCountry',
              'code',
            ),
            countryCode: countryCode,
            flagIcon: flagIcon,
            flags: flags.build(),
            id: BuiltValueNullFieldError.checkNotNull(
              id,
              r'LocationsModelsCountry',
              'id',
            ),
            name: BuiltValueNullFieldError.checkNotNull(
              name,
              r'LocationsModelsCountry',
              'name',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'cities';
        _cities?.build();

        _$failedField = 'flags';
        flags.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'LocationsModelsCountry',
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
