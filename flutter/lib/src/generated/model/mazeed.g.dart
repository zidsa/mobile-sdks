// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mazeed.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Mazeed extends Mazeed {
  @override
  final BuiltMap<String, JsonObject?> displayPlaces;
  @override
  final BuiltMap<String, JsonObject?> settings;

  factory _$Mazeed([void Function(MazeedBuilder)? updates]) =>
      (MazeedBuilder()..update(updates))._build();

  _$Mazeed._({required this.displayPlaces, required this.settings}) : super._();
  @override
  Mazeed rebuild(void Function(MazeedBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  MazeedBuilder toBuilder() => MazeedBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Mazeed &&
        displayPlaces == other.displayPlaces &&
        settings == other.settings;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, displayPlaces.hashCode);
    _$hash = $jc(_$hash, settings.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Mazeed')
          ..add('displayPlaces', displayPlaces)
          ..add('settings', settings))
        .toString();
  }
}

class MazeedBuilder implements Builder<Mazeed, MazeedBuilder> {
  _$Mazeed? _$v;

  MapBuilder<String, JsonObject?>? _displayPlaces;
  MapBuilder<String, JsonObject?> get displayPlaces =>
      _$this._displayPlaces ??= MapBuilder<String, JsonObject?>();
  set displayPlaces(MapBuilder<String, JsonObject?>? displayPlaces) =>
      _$this._displayPlaces = displayPlaces;

  MapBuilder<String, JsonObject?>? _settings;
  MapBuilder<String, JsonObject?> get settings =>
      _$this._settings ??= MapBuilder<String, JsonObject?>();
  set settings(MapBuilder<String, JsonObject?>? settings) =>
      _$this._settings = settings;

  MazeedBuilder() {
    Mazeed._defaults(this);
  }

  MazeedBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _displayPlaces = $v.displayPlaces.toBuilder();
      _settings = $v.settings.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Mazeed other) {
    _$v = other as _$Mazeed;
  }

  @override
  void update(void Function(MazeedBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Mazeed build() => _build();

  _$Mazeed _build() {
    _$Mazeed _$result;
    try {
      _$result =
          _$v ??
          _$Mazeed._(
            displayPlaces: displayPlaces.build(),
            settings: settings.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'displayPlaces';
        displayPlaces.build();
        _$failedField = 'settings';
        settings.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'Mazeed',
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
