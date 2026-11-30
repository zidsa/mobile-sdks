//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'passkey_login_verify_request.g.dart';

/// PasskeyLoginVerifyRequest
///
/// Properties:
/// * [credential] 
@BuiltValue()
abstract class PasskeyLoginVerifyRequest implements Built<PasskeyLoginVerifyRequest, PasskeyLoginVerifyRequestBuilder> {
  @BuiltValueField(wireName: r'credential')
  BuiltMap<String, JsonObject?> get credential;

  PasskeyLoginVerifyRequest._();

  factory PasskeyLoginVerifyRequest([void updates(PasskeyLoginVerifyRequestBuilder b)]) = _$PasskeyLoginVerifyRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PasskeyLoginVerifyRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PasskeyLoginVerifyRequest> get serializer => _$PasskeyLoginVerifyRequestSerializer();
}

class _$PasskeyLoginVerifyRequestSerializer implements PrimitiveSerializer<PasskeyLoginVerifyRequest> {
  @override
  final Iterable<Type> types = const [PasskeyLoginVerifyRequest, _$PasskeyLoginVerifyRequest];

  @override
  final String wireName = r'PasskeyLoginVerifyRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PasskeyLoginVerifyRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'credential';
    yield serializers.serialize(
      object.credential,
      specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    PasskeyLoginVerifyRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PasskeyLoginVerifyRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'credential':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>;
          result.credential.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PasskeyLoginVerifyRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PasskeyLoginVerifyRequestBuilder();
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

