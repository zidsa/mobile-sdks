//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'login_whitelist_response.g.dart';

/// LoginWhitelistResponse
///
/// Properties:
/// * [whitelisted] 
@BuiltValue()
abstract class LoginWhitelistResponse implements Built<LoginWhitelistResponse, LoginWhitelistResponseBuilder> {
  @BuiltValueField(wireName: r'whitelisted')
  bool get whitelisted;

  LoginWhitelistResponse._();

  factory LoginWhitelistResponse([void updates(LoginWhitelistResponseBuilder b)]) = _$LoginWhitelistResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(LoginWhitelistResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<LoginWhitelistResponse> get serializer => _$LoginWhitelistResponseSerializer();
}

class _$LoginWhitelistResponseSerializer implements PrimitiveSerializer<LoginWhitelistResponse> {
  @override
  final Iterable<Type> types = const [LoginWhitelistResponse, _$LoginWhitelistResponse];

  @override
  final String wireName = r'LoginWhitelistResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    LoginWhitelistResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'whitelisted';
    yield serializers.serialize(
      object.whitelisted,
      specifiedType: const FullType(bool),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    LoginWhitelistResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required LoginWhitelistResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'whitelisted':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.whitelisted = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  LoginWhitelistResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = LoginWhitelistResponseBuilder();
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

