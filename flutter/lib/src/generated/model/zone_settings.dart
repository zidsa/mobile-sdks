//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'zone_settings.g.dart';

/// ZoneSettings
///
/// Properties:
/// * [precision] 
/// * [selectionEnabled] 
/// * [selectionMode] 
@BuiltValue()
abstract class ZoneSettings implements Built<ZoneSettings, ZoneSettingsBuilder> {
  @BuiltValueField(wireName: r'precision')
  ZoneSettingsPrecisionEnum? get precision;
  // enum precisionEnum {  city,  coordinates,  };

  @BuiltValueField(wireName: r'selection_enabled')
  bool? get selectionEnabled;

  @BuiltValueField(wireName: r'selection_mode')
  ZoneSettingsSelectionModeEnum? get selectionMode;
  // enum selectionModeEnum {  automatic,  required_on_add_to_cart,  required_on_store_visit,  };

  ZoneSettings._();

  factory ZoneSettings([void updates(ZoneSettingsBuilder b)]) = _$ZoneSettings;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ZoneSettingsBuilder b) => b
      ..precision = ZoneSettingsPrecisionEnum.valueOf('city')
      ..selectionEnabled = false
      ..selectionMode = ZoneSettingsSelectionModeEnum.valueOf('automatic');

  @BuiltValueSerializer(custom: true)
  static Serializer<ZoneSettings> get serializer => _$ZoneSettingsSerializer();
}

class _$ZoneSettingsSerializer implements PrimitiveSerializer<ZoneSettings> {
  @override
  final Iterable<Type> types = const [ZoneSettings, _$ZoneSettings];

  @override
  final String wireName = r'ZoneSettings';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ZoneSettings object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.precision != null) {
      yield r'precision';
      yield serializers.serialize(
        object.precision,
        specifiedType: const FullType(ZoneSettingsPrecisionEnum),
      );
    }
    if (object.selectionEnabled != null) {
      yield r'selection_enabled';
      yield serializers.serialize(
        object.selectionEnabled,
        specifiedType: const FullType(bool),
      );
    }
    if (object.selectionMode != null) {
      yield r'selection_mode';
      yield serializers.serialize(
        object.selectionMode,
        specifiedType: const FullType(ZoneSettingsSelectionModeEnum),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ZoneSettings object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ZoneSettingsBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'precision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ZoneSettingsPrecisionEnum),
          ) as ZoneSettingsPrecisionEnum;
          result.precision = valueDes;
          break;
        case r'selection_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.selectionEnabled = valueDes;
          break;
        case r'selection_mode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ZoneSettingsSelectionModeEnum),
          ) as ZoneSettingsSelectionModeEnum;
          result.selectionMode = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ZoneSettings deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ZoneSettingsBuilder();
    final serializedList = (serialized as Iterable<Object?>).toList();
    final unhandled = <Object?>[];
    _deserializeProperties(
      serializers,
      serialized,
      specifiedType: specifiedType,
      serializedList: serializedList,
      unhandled: unhandled,
      result: result,
    );
    return result.build();
  }
}

class ZoneSettingsPrecisionEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'city')
  static const ZoneSettingsPrecisionEnum city = _$zoneSettingsPrecisionEnum_city;
  @BuiltValueEnumConst(wireName: r'coordinates')
  static const ZoneSettingsPrecisionEnum coordinates = _$zoneSettingsPrecisionEnum_coordinates;

  static Serializer<ZoneSettingsPrecisionEnum> get serializer => _$zoneSettingsPrecisionEnumSerializer;

  const ZoneSettingsPrecisionEnum._(String name): super(name);

  static BuiltSet<ZoneSettingsPrecisionEnum> get values => _$zoneSettingsPrecisionEnumValues;
  static ZoneSettingsPrecisionEnum valueOf(String name) => _$zoneSettingsPrecisionEnumValueOf(name);
}

class ZoneSettingsSelectionModeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'automatic')
  static const ZoneSettingsSelectionModeEnum automatic = _$zoneSettingsSelectionModeEnum_automatic;
  @BuiltValueEnumConst(wireName: r'required_on_add_to_cart')
  static const ZoneSettingsSelectionModeEnum requiredOnAddToCart = _$zoneSettingsSelectionModeEnum_requiredOnAddToCart;
  @BuiltValueEnumConst(wireName: r'required_on_store_visit')
  static const ZoneSettingsSelectionModeEnum requiredOnStoreVisit = _$zoneSettingsSelectionModeEnum_requiredOnStoreVisit;

  static Serializer<ZoneSettingsSelectionModeEnum> get serializer => _$zoneSettingsSelectionModeEnumSerializer;

  const ZoneSettingsSelectionModeEnum._(String name): super(name);

  static BuiltSet<ZoneSettingsSelectionModeEnum> get values => _$zoneSettingsSelectionModeEnumValues;
  static ZoneSettingsSelectionModeEnum valueOf(String name) => _$zoneSettingsSelectionModeEnumValueOf(name);
}

