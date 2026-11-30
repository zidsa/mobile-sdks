//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/passkey.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'passkey_register_response.g.dart';

/// PasskeyRegisterResponse
///
/// Properties:
/// * [passkey] 
@BuiltValue()
abstract class PasskeyRegisterResponse implements Built<PasskeyRegisterResponse, PasskeyRegisterResponseBuilder> {
  @BuiltValueField(wireName: r'passkey')
  Passkey get passkey;

  PasskeyRegisterResponse._();

  factory PasskeyRegisterResponse([void updates(PasskeyRegisterResponseBuilder b)]) = _$PasskeyRegisterResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PasskeyRegisterResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PasskeyRegisterResponse> get serializer => _$PasskeyRegisterResponseSerializer();
}

class _$PasskeyRegisterResponseSerializer implements PrimitiveSerializer<PasskeyRegisterResponse> {
  @override
  final Iterable<Type> types = const [PasskeyRegisterResponse, _$PasskeyRegisterResponse];

  @override
  final String wireName = r'PasskeyRegisterResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PasskeyRegisterResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'passkey';
    yield serializers.serialize(
      object.passkey,
      specifiedType: const FullType(Passkey),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    PasskeyRegisterResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PasskeyRegisterResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'passkey':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Passkey),
          ) as Passkey;
          result.passkey.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PasskeyRegisterResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PasskeyRegisterResponseBuilder();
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

