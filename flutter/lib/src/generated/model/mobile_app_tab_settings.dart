//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'mobile_app_tab_settings.g.dart';

/// MobileAppTabSettings
///
/// Properties:
/// * [developerName] 
/// * [icon] 
/// * [isActive] 
/// * [name] 
/// * [promotionDescription] 
@BuiltValue()
abstract class MobileAppTabSettings implements Built<MobileAppTabSettings, MobileAppTabSettingsBuilder> {
  @BuiltValueField(wireName: r'developer_name')
  BuiltMap<String, JsonObject?>? get developerName;

  @BuiltValueField(wireName: r'icon')
  String? get icon;

  @BuiltValueField(wireName: r'is_active')
  bool? get isActive;

  @BuiltValueField(wireName: r'name')
  BuiltMap<String, JsonObject?>? get name;

  @BuiltValueField(wireName: r'promotion_description')
  BuiltMap<String, JsonObject?>? get promotionDescription;

  MobileAppTabSettings._();

  factory MobileAppTabSettings([void updates(MobileAppTabSettingsBuilder b)]) = _$MobileAppTabSettings;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(MobileAppTabSettingsBuilder b) => b
      ..isActive = false;

  @BuiltValueSerializer(custom: true)
  static Serializer<MobileAppTabSettings> get serializer => _$MobileAppTabSettingsSerializer();
}

class _$MobileAppTabSettingsSerializer implements PrimitiveSerializer<MobileAppTabSettings> {
  @override
  final Iterable<Type> types = const [MobileAppTabSettings, _$MobileAppTabSettings];

  @override
  final String wireName = r'MobileAppTabSettings';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    MobileAppTabSettings object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.developerName != null) {
      yield r'developer_name';
      yield serializers.serialize(
        object.developerName,
        specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
      );
    }
    if (object.icon != null) {
      yield r'icon';
      yield serializers.serialize(
        object.icon,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.isActive != null) {
      yield r'is_active';
      yield serializers.serialize(
        object.isActive,
        specifiedType: const FullType(bool),
      );
    }
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
      );
    }
    if (object.promotionDescription != null) {
      yield r'promotion_description';
      yield serializers.serialize(
        object.promotionDescription,
        specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    MobileAppTabSettings object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required MobileAppTabSettingsBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'developer_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>?;
          if (valueDes == null) continue;
          result.developerName.replace(valueDes);
          break;
        case r'icon':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.icon = valueDes;
          break;
        case r'is_active':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isActive = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>?;
          if (valueDes == null) continue;
          result.name.replace(valueDes);
          break;
        case r'promotion_description':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>?;
          if (valueDes == null) continue;
          result.promotionDescription.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  MobileAppTabSettings deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = MobileAppTabSettingsBuilder();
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

