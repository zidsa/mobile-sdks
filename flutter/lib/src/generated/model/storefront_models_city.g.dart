// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'storefront_models_city.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$StorefrontModelsCity extends StorefrontModelsCity {
  @override
  final CommonModelsCountry country;
  @override
  final int id;
  @override
  final String name;
  @override
  final BuiltMap<String, String>? names;

  factory _$StorefrontModelsCity([
    void Function(StorefrontModelsCityBuilder)? updates,
  ]) => (StorefrontModelsCityBuilder()..update(updates))._build();

  _$StorefrontModelsCity._({
    required this.country,
    required this.id,
    required this.name,
    this.names,
  }) : super._();
  @override
  StorefrontModelsCity rebuild(
    void Function(StorefrontModelsCityBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  StorefrontModelsCityBuilder toBuilder() =>
      StorefrontModelsCityBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is StorefrontModelsCity &&
        country == other.country &&
        id == other.id &&
        name == other.name &&
        names == other.names;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, country.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, names.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'StorefrontModelsCity')
          ..add('country', country)
          ..add('id', id)
          ..add('name', name)
          ..add('names', names))
        .toString();
  }
}

class StorefrontModelsCityBuilder
    implements Builder<StorefrontModelsCity, StorefrontModelsCityBuilder> {
  _$StorefrontModelsCity? _$v;

  CommonModelsCountryBuilder? _country;
  CommonModelsCountryBuilder get country =>
      _$this._country ??= CommonModelsCountryBuilder();
  set country(CommonModelsCountryBuilder? country) => _$this._country = country;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  MapBuilder<String, String>? _names;
  MapBuilder<String, String> get names =>
      _$this._names ??= MapBuilder<String, String>();
  set names(MapBuilder<String, String>? names) => _$this._names = names;

  StorefrontModelsCityBuilder() {
    StorefrontModelsCity._defaults(this);
  }

  StorefrontModelsCityBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _country = $v.country.toBuilder();
      _id = $v.id;
      _name = $v.name;
      _names = $v.names?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(StorefrontModelsCity other) {
    _$v = other as _$StorefrontModelsCity;
  }

  @override
  void update(void Function(StorefrontModelsCityBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  StorefrontModelsCity build() => _build();

  _$StorefrontModelsCity _build() {
    _$StorefrontModelsCity _$result;
    try {
      _$result =
          _$v ??
          _$StorefrontModelsCity._(
            country: country.build(),
            id: BuiltValueNullFieldError.checkNotNull(
              id,
              r'StorefrontModelsCity',
              'id',
            ),
            name: BuiltValueNullFieldError.checkNotNull(
              name,
              r'StorefrontModelsCity',
              'name',
            ),
            names: _names?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'country';
        country.build();

        _$failedField = 'names';
        _names?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'StorefrontModelsCity',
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
