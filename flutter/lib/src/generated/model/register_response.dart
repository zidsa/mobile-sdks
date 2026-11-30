//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'register_response.g.dart';

/// RegisterResponse
///
/// Properties:
/// * [channel] 
/// * [customerId] 
/// * [emailHidden] 
/// * [loginType] 
/// * [mobile] 
/// * [status] 
@BuiltValue()
abstract class RegisterResponse implements Built<RegisterResponse, RegisterResponseBuilder> {
  @BuiltValueField(wireName: r'channel')
  RegisterResponseChannelEnum? get channel;
  // enum channelEnum {  sms,  email,  whatsapp,  };

  @BuiltValueField(wireName: r'customer_id')
  int? get customerId;

  @BuiltValueField(wireName: r'email_hidden')
  String? get emailHidden;

  @BuiltValueField(wireName: r'login_type')
  RegisterResponseLoginTypeEnum get loginType;
  // enum loginTypeEnum {  signup,  signin,  email_signin,  };

  @BuiltValueField(wireName: r'mobile')
  String? get mobile;

  @BuiltValueField(wireName: r'status')
  RegisterResponseStatusEnum get status;
  // enum statusEnum {  registration_success_verification_sent,  registration_success_email_verification_sent,  signup_failed,  };

  RegisterResponse._();

  factory RegisterResponse([void updates(RegisterResponseBuilder b)]) = _$RegisterResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RegisterResponseBuilder b) => b
      ..channel = RegisterResponseChannelEnum.valueOf('sms');

  @BuiltValueSerializer(custom: true)
  static Serializer<RegisterResponse> get serializer => _$RegisterResponseSerializer();
}

class _$RegisterResponseSerializer implements PrimitiveSerializer<RegisterResponse> {
  @override
  final Iterable<Type> types = const [RegisterResponse, _$RegisterResponse];

  @override
  final String wireName = r'RegisterResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RegisterResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.channel != null) {
      yield r'channel';
      yield serializers.serialize(
        object.channel,
        specifiedType: const FullType(RegisterResponseChannelEnum),
      );
    }
    if (object.customerId != null) {
      yield r'customer_id';
      yield serializers.serialize(
        object.customerId,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.emailHidden != null) {
      yield r'email_hidden';
      yield serializers.serialize(
        object.emailHidden,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'login_type';
    yield serializers.serialize(
      object.loginType,
      specifiedType: const FullType(RegisterResponseLoginTypeEnum),
    );
    if (object.mobile != null) {
      yield r'mobile';
      yield serializers.serialize(
        object.mobile,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(RegisterResponseStatusEnum),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    RegisterResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RegisterResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'channel':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(RegisterResponseChannelEnum),
          ) as RegisterResponseChannelEnum;
          result.channel = valueDes;
          break;
        case r'customer_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.customerId = valueDes;
          break;
        case r'email_hidden':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.emailHidden = valueDes;
          break;
        case r'login_type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(RegisterResponseLoginTypeEnum),
          ) as RegisterResponseLoginTypeEnum;
          result.loginType = valueDes;
          break;
        case r'mobile':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.mobile = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(RegisterResponseStatusEnum),
          ) as RegisterResponseStatusEnum;
          result.status = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RegisterResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RegisterResponseBuilder();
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

class RegisterResponseChannelEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'sms')
  static const RegisterResponseChannelEnum sms = _$registerResponseChannelEnum_sms;
  @BuiltValueEnumConst(wireName: r'email')
  static const RegisterResponseChannelEnum email = _$registerResponseChannelEnum_email;
  @BuiltValueEnumConst(wireName: r'whatsapp')
  static const RegisterResponseChannelEnum whatsapp = _$registerResponseChannelEnum_whatsapp;

  static Serializer<RegisterResponseChannelEnum> get serializer => _$registerResponseChannelEnumSerializer;

  const RegisterResponseChannelEnum._(String name): super(name);

  static BuiltSet<RegisterResponseChannelEnum> get values => _$registerResponseChannelEnumValues;
  static RegisterResponseChannelEnum valueOf(String name) => _$registerResponseChannelEnumValueOf(name);
}

class RegisterResponseLoginTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'signup')
  static const RegisterResponseLoginTypeEnum signup = _$registerResponseLoginTypeEnum_signup;
  @BuiltValueEnumConst(wireName: r'signin')
  static const RegisterResponseLoginTypeEnum signin = _$registerResponseLoginTypeEnum_signin;
  @BuiltValueEnumConst(wireName: r'email_signin')
  static const RegisterResponseLoginTypeEnum emailSignin = _$registerResponseLoginTypeEnum_emailSignin;

  static Serializer<RegisterResponseLoginTypeEnum> get serializer => _$registerResponseLoginTypeEnumSerializer;

  const RegisterResponseLoginTypeEnum._(String name): super(name);

  static BuiltSet<RegisterResponseLoginTypeEnum> get values => _$registerResponseLoginTypeEnumValues;
  static RegisterResponseLoginTypeEnum valueOf(String name) => _$registerResponseLoginTypeEnumValueOf(name);
}

class RegisterResponseStatusEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'registration_success_verification_sent')
  static const RegisterResponseStatusEnum registrationSuccessVerificationSent = _$registerResponseStatusEnum_registrationSuccessVerificationSent;
  @BuiltValueEnumConst(wireName: r'registration_success_email_verification_sent')
  static const RegisterResponseStatusEnum registrationSuccessEmailVerificationSent = _$registerResponseStatusEnum_registrationSuccessEmailVerificationSent;
  @BuiltValueEnumConst(wireName: r'signup_failed')
  static const RegisterResponseStatusEnum signupFailed = _$registerResponseStatusEnum_signupFailed;

  static Serializer<RegisterResponseStatusEnum> get serializer => _$registerResponseStatusEnumSerializer;

  const RegisterResponseStatusEnum._(String name): super(name);

  static BuiltSet<RegisterResponseStatusEnum> get values => _$registerResponseStatusEnumValues;
  static RegisterResponseStatusEnum valueOf(String name) => _$registerResponseStatusEnumValueOf(name);
}

