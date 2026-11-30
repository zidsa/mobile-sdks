//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'custom_option.g.dart';

/// CustomOption
///
/// Properties:
/// * [groupId] 
/// * [priceSettings] 
/// * [type] 
/// * [value] 
@BuiltValue()
abstract class CustomOption implements Built<CustomOption, CustomOptionBuilder> {
  @BuiltValueField(wireName: r'group_id')
  String get groupId;

  @BuiltValueField(wireName: r'price_settings')
  JsonObject? get priceSettings;

  @BuiltValueField(wireName: r'type')
  JsonObject? get type;

  @BuiltValueField(wireName: r'value')
  JsonObject? get value;

  CustomOption._();

  factory CustomOption([void updates(CustomOptionBuilder b)]) = _$CustomOption;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CustomOptionBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CustomOption> get serializer => _$CustomOptionSerializer();
}

class _$CustomOptionSerializer implements PrimitiveSerializer<CustomOption> {
  @override
  final Iterable<Type> types = const [CustomOption, _$CustomOption];

  @override
  final String wireName = r'CustomOption';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CustomOption object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'group_id';
    yield serializers.serialize(
      object.groupId,
      specifiedType: const FullType(String),
    );
    if (object.priceSettings != null) {
      yield r'price_settings';
      yield serializers.serialize(
        object.priceSettings,
        specifiedType: const FullType.nullable(JsonObject),
      );
    }
    yield r'type';
    yield object.type == null ? null : serializers.serialize(
      object.type,
      specifiedType: const FullType.nullable(JsonObject),
    );
    if (object.value != null) {
      yield r'value';
      yield serializers.serialize(
        object.value,
        specifiedType: const FullType.nullable(JsonObject),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    CustomOption object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CustomOptionBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'group_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.groupId = valueDes;
          break;
        case r'price_settings':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
          result.priceSettings = valueDes;
          break;
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
          result.type = valueDes;
          break;
        case r'value':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
          result.value = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CustomOption deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CustomOptionBuilder();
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

