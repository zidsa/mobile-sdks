// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mobile_app_tab_settings.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$MobileAppTabSettings extends MobileAppTabSettings {
  @override
  final BuiltMap<String, JsonObject?>? developerName;
  @override
  final String? icon;
  @override
  final bool? isActive;
  @override
  final BuiltMap<String, JsonObject?>? name;
  @override
  final BuiltMap<String, JsonObject?>? promotionDescription;

  factory _$MobileAppTabSettings([
    void Function(MobileAppTabSettingsBuilder)? updates,
  ]) => (MobileAppTabSettingsBuilder()..update(updates))._build();

  _$MobileAppTabSettings._({
    this.developerName,
    this.icon,
    this.isActive,
    this.name,
    this.promotionDescription,
  }) : super._();
  @override
  MobileAppTabSettings rebuild(
    void Function(MobileAppTabSettingsBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  MobileAppTabSettingsBuilder toBuilder() =>
      MobileAppTabSettingsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is MobileAppTabSettings &&
        developerName == other.developerName &&
        icon == other.icon &&
        isActive == other.isActive &&
        name == other.name &&
        promotionDescription == other.promotionDescription;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, developerName.hashCode);
    _$hash = $jc(_$hash, icon.hashCode);
    _$hash = $jc(_$hash, isActive.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, promotionDescription.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'MobileAppTabSettings')
          ..add('developerName', developerName)
          ..add('icon', icon)
          ..add('isActive', isActive)
          ..add('name', name)
          ..add('promotionDescription', promotionDescription))
        .toString();
  }
}

class MobileAppTabSettingsBuilder
    implements Builder<MobileAppTabSettings, MobileAppTabSettingsBuilder> {
  _$MobileAppTabSettings? _$v;

  MapBuilder<String, JsonObject?>? _developerName;
  MapBuilder<String, JsonObject?> get developerName =>
      _$this._developerName ??= MapBuilder<String, JsonObject?>();
  set developerName(MapBuilder<String, JsonObject?>? developerName) =>
      _$this._developerName = developerName;

  String? _icon;
  String? get icon => _$this._icon;
  set icon(String? icon) => _$this._icon = icon;

  bool? _isActive;
  bool? get isActive => _$this._isActive;
  set isActive(bool? isActive) => _$this._isActive = isActive;

  MapBuilder<String, JsonObject?>? _name;
  MapBuilder<String, JsonObject?> get name =>
      _$this._name ??= MapBuilder<String, JsonObject?>();
  set name(MapBuilder<String, JsonObject?>? name) => _$this._name = name;

  MapBuilder<String, JsonObject?>? _promotionDescription;
  MapBuilder<String, JsonObject?> get promotionDescription =>
      _$this._promotionDescription ??= MapBuilder<String, JsonObject?>();
  set promotionDescription(
    MapBuilder<String, JsonObject?>? promotionDescription,
  ) => _$this._promotionDescription = promotionDescription;

  MobileAppTabSettingsBuilder() {
    MobileAppTabSettings._defaults(this);
  }

  MobileAppTabSettingsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _developerName = $v.developerName?.toBuilder();
      _icon = $v.icon;
      _isActive = $v.isActive;
      _name = $v.name?.toBuilder();
      _promotionDescription = $v.promotionDescription?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(MobileAppTabSettings other) {
    _$v = other as _$MobileAppTabSettings;
  }

  @override
  void update(void Function(MobileAppTabSettingsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  MobileAppTabSettings build() => _build();

  _$MobileAppTabSettings _build() {
    _$MobileAppTabSettings _$result;
    try {
      _$result =
          _$v ??
          _$MobileAppTabSettings._(
            developerName: _developerName?.build(),
            icon: icon,
            isActive: isActive,
            name: _name?.build(),
            promotionDescription: _promotionDescription?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'developerName';
        _developerName?.build();

        _$failedField = 'name';
        _name?.build();
        _$failedField = 'promotionDescription';
        _promotionDescription?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'MobileAppTabSettings',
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
