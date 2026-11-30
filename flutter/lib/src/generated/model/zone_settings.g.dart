// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'zone_settings.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ZoneSettingsPrecisionEnum _$zoneSettingsPrecisionEnum_city =
    const ZoneSettingsPrecisionEnum._('city');
const ZoneSettingsPrecisionEnum _$zoneSettingsPrecisionEnum_coordinates =
    const ZoneSettingsPrecisionEnum._('coordinates');

ZoneSettingsPrecisionEnum _$zoneSettingsPrecisionEnumValueOf(String name) {
  switch (name) {
    case 'city':
      return _$zoneSettingsPrecisionEnum_city;
    case 'coordinates':
      return _$zoneSettingsPrecisionEnum_coordinates;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ZoneSettingsPrecisionEnum> _$zoneSettingsPrecisionEnumValues =
    BuiltSet<ZoneSettingsPrecisionEnum>(const <ZoneSettingsPrecisionEnum>[
      _$zoneSettingsPrecisionEnum_city,
      _$zoneSettingsPrecisionEnum_coordinates,
    ]);

const ZoneSettingsSelectionModeEnum _$zoneSettingsSelectionModeEnum_automatic =
    const ZoneSettingsSelectionModeEnum._('automatic');
const ZoneSettingsSelectionModeEnum
_$zoneSettingsSelectionModeEnum_requiredOnAddToCart =
    const ZoneSettingsSelectionModeEnum._('requiredOnAddToCart');
const ZoneSettingsSelectionModeEnum
_$zoneSettingsSelectionModeEnum_requiredOnStoreVisit =
    const ZoneSettingsSelectionModeEnum._('requiredOnStoreVisit');

ZoneSettingsSelectionModeEnum _$zoneSettingsSelectionModeEnumValueOf(
  String name,
) {
  switch (name) {
    case 'automatic':
      return _$zoneSettingsSelectionModeEnum_automatic;
    case 'requiredOnAddToCart':
      return _$zoneSettingsSelectionModeEnum_requiredOnAddToCart;
    case 'requiredOnStoreVisit':
      return _$zoneSettingsSelectionModeEnum_requiredOnStoreVisit;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ZoneSettingsSelectionModeEnum>
_$zoneSettingsSelectionModeEnumValues = BuiltSet<ZoneSettingsSelectionModeEnum>(
  const <ZoneSettingsSelectionModeEnum>[
    _$zoneSettingsSelectionModeEnum_automatic,
    _$zoneSettingsSelectionModeEnum_requiredOnAddToCart,
    _$zoneSettingsSelectionModeEnum_requiredOnStoreVisit,
  ],
);

Serializer<ZoneSettingsPrecisionEnum> _$zoneSettingsPrecisionEnumSerializer =
    _$ZoneSettingsPrecisionEnumSerializer();
Serializer<ZoneSettingsSelectionModeEnum>
_$zoneSettingsSelectionModeEnumSerializer =
    _$ZoneSettingsSelectionModeEnumSerializer();

class _$ZoneSettingsPrecisionEnumSerializer
    implements PrimitiveSerializer<ZoneSettingsPrecisionEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'city': 'city',
    'coordinates': 'coordinates',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'city': 'city',
    'coordinates': 'coordinates',
  };

  @override
  final Iterable<Type> types = const <Type>[ZoneSettingsPrecisionEnum];
  @override
  final String wireName = 'ZoneSettingsPrecisionEnum';

  @override
  Object serialize(
    Serializers serializers,
    ZoneSettingsPrecisionEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  ZoneSettingsPrecisionEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => ZoneSettingsPrecisionEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$ZoneSettingsSelectionModeEnumSerializer
    implements PrimitiveSerializer<ZoneSettingsSelectionModeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'automatic': 'automatic',
    'requiredOnAddToCart': 'required_on_add_to_cart',
    'requiredOnStoreVisit': 'required_on_store_visit',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'automatic': 'automatic',
    'required_on_add_to_cart': 'requiredOnAddToCart',
    'required_on_store_visit': 'requiredOnStoreVisit',
  };

  @override
  final Iterable<Type> types = const <Type>[ZoneSettingsSelectionModeEnum];
  @override
  final String wireName = 'ZoneSettingsSelectionModeEnum';

  @override
  Object serialize(
    Serializers serializers,
    ZoneSettingsSelectionModeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  ZoneSettingsSelectionModeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => ZoneSettingsSelectionModeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$ZoneSettings extends ZoneSettings {
  @override
  final ZoneSettingsPrecisionEnum? precision;
  @override
  final bool? selectionEnabled;
  @override
  final ZoneSettingsSelectionModeEnum? selectionMode;

  factory _$ZoneSettings([void Function(ZoneSettingsBuilder)? updates]) =>
      (ZoneSettingsBuilder()..update(updates))._build();

  _$ZoneSettings._({this.precision, this.selectionEnabled, this.selectionMode})
    : super._();
  @override
  ZoneSettings rebuild(void Function(ZoneSettingsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ZoneSettingsBuilder toBuilder() => ZoneSettingsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ZoneSettings &&
        precision == other.precision &&
        selectionEnabled == other.selectionEnabled &&
        selectionMode == other.selectionMode;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, precision.hashCode);
    _$hash = $jc(_$hash, selectionEnabled.hashCode);
    _$hash = $jc(_$hash, selectionMode.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ZoneSettings')
          ..add('precision', precision)
          ..add('selectionEnabled', selectionEnabled)
          ..add('selectionMode', selectionMode))
        .toString();
  }
}

class ZoneSettingsBuilder
    implements Builder<ZoneSettings, ZoneSettingsBuilder> {
  _$ZoneSettings? _$v;

  ZoneSettingsPrecisionEnum? _precision;
  ZoneSettingsPrecisionEnum? get precision => _$this._precision;
  set precision(ZoneSettingsPrecisionEnum? precision) =>
      _$this._precision = precision;

  bool? _selectionEnabled;
  bool? get selectionEnabled => _$this._selectionEnabled;
  set selectionEnabled(bool? selectionEnabled) =>
      _$this._selectionEnabled = selectionEnabled;

  ZoneSettingsSelectionModeEnum? _selectionMode;
  ZoneSettingsSelectionModeEnum? get selectionMode => _$this._selectionMode;
  set selectionMode(ZoneSettingsSelectionModeEnum? selectionMode) =>
      _$this._selectionMode = selectionMode;

  ZoneSettingsBuilder() {
    ZoneSettings._defaults(this);
  }

  ZoneSettingsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _precision = $v.precision;
      _selectionEnabled = $v.selectionEnabled;
      _selectionMode = $v.selectionMode;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ZoneSettings other) {
    _$v = other as _$ZoneSettings;
  }

  @override
  void update(void Function(ZoneSettingsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ZoneSettings build() => _build();

  _$ZoneSettings _build() {
    final _$result =
        _$v ??
        _$ZoneSettings._(
          precision: precision,
          selectionEnabled: selectionEnabled,
          selectionMode: selectionMode,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
