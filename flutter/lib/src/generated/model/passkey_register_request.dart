//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'passkey_register_request.g.dart';

/// PasskeyRegisterRequest
///
/// Properties:
/// * [credential] 
/// * [name] 
@BuiltValue()
abstract class PasskeyRegisterRequest implements Built<PasskeyRegisterRequest, PasskeyRegisterRequestBuilder> {
  @BuiltValueField(wireName: r'credential')
  BuiltMap<String, JsonObject?> get credential;

  @BuiltValueField(wireName: r'name')
  String? get name;

  PasskeyRegisterRequest._();

  factory PasskeyRegisterRequest([void updates(PasskeyRegisterRequestBuilder b)]) = _$PasskeyRegisterRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PasskeyRegisterRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PasskeyRegisterRequest> get serializer => _$PasskeyRegisterRequestSerializer();
}

class _$PasskeyRegisterRequestSerializer implements PrimitiveSerializer<PasskeyRegisterRequest> {
  @override
  final Iterable<Type> types = const [PasskeyRegisterRequest, _$PasskeyRegisterRequest];

  @override
  final String wireName = r'PasskeyRegisterRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PasskeyRegisterRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'credential';
    yield serializers.serialize(
      object.credential,
      specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
    );
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    PasskeyRegisterRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PasskeyRegisterRequestBuilder result,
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
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.name = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PasskeyRegisterRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PasskeyRegisterRequestBuilder();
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

