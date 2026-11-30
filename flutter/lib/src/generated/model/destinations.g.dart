// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'destinations.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Destinations extends Destinations {
  @override
  final BuiltList<LocationsModelsCountry> countries;
  @override
  final BuiltMap<String, LocationsModelsCity>? defaultCities;

  factory _$Destinations([void Function(DestinationsBuilder)? updates]) =>
      (DestinationsBuilder()..update(updates))._build();

  _$Destinations._({required this.countries, this.defaultCities}) : super._();
  @override
  Destinations rebuild(void Function(DestinationsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  DestinationsBuilder toBuilder() => DestinationsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Destinations &&
        countries == other.countries &&
        defaultCities == other.defaultCities;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, countries.hashCode);
    _$hash = $jc(_$hash, defaultCities.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Destinations')
          ..add('countries', countries)
          ..add('defaultCities', defaultCities))
        .toString();
  }
}

class DestinationsBuilder
    implements Builder<Destinations, DestinationsBuilder> {
  _$Destinations? _$v;

  ListBuilder<LocationsModelsCountry>? _countries;
  ListBuilder<LocationsModelsCountry> get countries =>
      _$this._countries ??= ListBuilder<LocationsModelsCountry>();
  set countries(ListBuilder<LocationsModelsCountry>? countries) =>
      _$this._countries = countries;

  MapBuilder<String, LocationsModelsCity>? _defaultCities;
  MapBuilder<String, LocationsModelsCity> get defaultCities =>
      _$this._defaultCities ??= MapBuilder<String, LocationsModelsCity>();
  set defaultCities(MapBuilder<String, LocationsModelsCity>? defaultCities) =>
      _$this._defaultCities = defaultCities;

  DestinationsBuilder() {
    Destinations._defaults(this);
  }

  DestinationsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _countries = $v.countries.toBuilder();
      _defaultCities = $v.defaultCities?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Destinations other) {
    _$v = other as _$Destinations;
  }

  @override
  void update(void Function(DestinationsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Destinations build() => _build();

  _$Destinations _build() {
    _$Destinations _$result;
    try {
      _$result =
          _$v ??
          _$Destinations._(
            countries: countries.build(),
            defaultCities: _defaultCities?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'countries';
        countries.build();
        _$failedField = 'defaultCities';
        _defaultCities?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'Destinations',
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
