//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'passkey_options_response.g.dart';

/// PasskeyOptionsResponse
///
/// Properties:
/// * [options] 
@BuiltValue()
abstract class PasskeyOptionsResponse implements Built<PasskeyOptionsResponse, PasskeyOptionsResponseBuilder> {
  @BuiltValueField(wireName: r'options')
  BuiltMap<String, JsonObject?> get options;

  PasskeyOptionsResponse._();

  factory PasskeyOptionsResponse([void updates(PasskeyOptionsResponseBuilder b)]) = _$PasskeyOptionsResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PasskeyOptionsResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PasskeyOptionsResponse> get serializer => _$PasskeyOptionsResponseSerializer();
}

class _$PasskeyOptionsResponseSerializer implements PrimitiveSerializer<PasskeyOptionsResponse> {
  @override
  final Iterable<Type> types = const [PasskeyOptionsResponse, _$PasskeyOptionsResponse];

  @override
  final String wireName = r'PasskeyOptionsResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PasskeyOptionsResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'options';
    yield serializers.serialize(
      object.options,
      specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    PasskeyOptionsResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PasskeyOptionsResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'options':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>;
          result.options.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PasskeyOptionsResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PasskeyOptionsResponseBuilder();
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

