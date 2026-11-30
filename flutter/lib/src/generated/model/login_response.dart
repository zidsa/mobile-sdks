//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'login_response.g.dart';

/// LoginResponse
///
/// Properties:
/// * [cartSessionId] 
/// * [channel] 
/// * [countryCode] 
/// * [customerId] 
/// * [email] 
/// * [emailExists] 
/// * [hasAddresses] 
/// * [isActiveAbandonedCartMerged] 
/// * [loginType] 
/// * [mobile] 
/// * [mobileNumber] 
/// * [sentAt] 
/// * [status] 
@BuiltValue()
abstract class LoginResponse implements Built<LoginResponse, LoginResponseBuilder> {
  @BuiltValueField(wireName: r'cart_session_id')
  String? get cartSessionId;

  @BuiltValueField(wireName: r'channel')
  LoginResponseChannelEnum? get channel;
  // enum channelEnum {  sms,  email,  whatsapp,  };

  @BuiltValueField(wireName: r'country_code')
  String? get countryCode;

  @BuiltValueField(wireName: r'customer_id')
  int? get customerId;

  @BuiltValueField(wireName: r'email')
  String? get email;

  @BuiltValueField(wireName: r'email_exists')
  bool? get emailExists;

  @BuiltValueField(wireName: r'has_addresses')
  bool? get hasAddresses;

  @BuiltValueField(wireName: r'is_active_abandoned_cart_merged')
  bool? get isActiveAbandonedCartMerged;

  @BuiltValueField(wireName: r'login_type')
  JsonObject? get loginType;

  @BuiltValueField(wireName: r'mobile')
  String? get mobile;

  @BuiltValueField(wireName: r'mobile_number')
  String? get mobileNumber;

  @BuiltValueField(wireName: r'sent_at')
  String? get sentAt;

  @BuiltValueField(wireName: r'status')
  JsonObject? get status;

  LoginResponse._();

  factory LoginResponse([void updates(LoginResponseBuilder b)]) = _$LoginResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(LoginResponseBuilder b) => b
      ..channel = LoginResponseChannelEnum.valueOf('sms');

  @BuiltValueSerializer(custom: true)
  static Serializer<LoginResponse> get serializer => _$LoginResponseSerializer();
}

class _$LoginResponseSerializer implements PrimitiveSerializer<LoginResponse> {
  @override
  final Iterable<Type> types = const [LoginResponse, _$LoginResponse];

  @override
  final String wireName = r'LoginResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    LoginResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.cartSessionId != null) {
      yield r'cart_session_id';
      yield serializers.serialize(
        object.cartSessionId,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.channel != null) {
      yield r'channel';
      yield serializers.serialize(
        object.channel,
        specifiedType: const FullType(LoginResponseChannelEnum),
      );
    }
    if (object.countryCode != null) {
      yield r'country_code';
      yield serializers.serialize(
        object.countryCode,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.customerId != null) {
      yield r'customer_id';
      yield serializers.serialize(
        object.customerId,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.email != null) {
      yield r'email';
      yield serializers.serialize(
        object.email,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.emailExists != null) {
      yield r'email_exists';
      yield serializers.serialize(
        object.emailExists,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.hasAddresses != null) {
      yield r'has_addresses';
      yield serializers.serialize(
        object.hasAddresses,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.isActiveAbandonedCartMerged != null) {
      yield r'is_active_abandoned_cart_merged';
      yield serializers.serialize(
        object.isActiveAbandonedCartMerged,
        specifiedType: const FullType.nullable(bool),
      );
    }
    yield r'login_type';
    yield object.loginType == null ? null : serializers.serialize(
      object.loginType,
      specifiedType: const FullType.nullable(JsonObject),
    );
    if (object.mobile != null) {
      yield r'mobile';
      yield serializers.serialize(
        object.mobile,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.mobileNumber != null) {
      yield r'mobile_number';
      yield serializers.serialize(
        object.mobileNumber,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.sentAt != null) {
      yield r'sent_at';
      yield serializers.serialize(
        object.sentAt,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'status';
    yield object.status == null ? null : serializers.serialize(
      object.status,
      specifiedType: const FullType.nullable(JsonObject),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    LoginResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required LoginResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'cart_session_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.cartSessionId = valueDes;
          break;
        case r'channel':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(LoginResponseChannelEnum),
          ) as LoginResponseChannelEnum;
          result.channel = valueDes;
          break;
        case r'country_code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.countryCode = valueDes;
          break;
        case r'customer_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.customerId = valueDes;
          break;
        case r'email':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.email = valueDes;
          break;
        case r'email_exists':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.emailExists = valueDes;
          break;
        case r'has_addresses':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.hasAddresses = valueDes;
          break;
        case r'is_active_abandoned_cart_merged':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isActiveAbandonedCartMerged = valueDes;
          break;
        case r'login_type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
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
        case r'mobile_number':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.mobileNumber = valueDes;
          break;
        case r'sent_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.sentAt = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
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
  LoginResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = LoginResponseBuilder();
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

class LoginResponseChannelEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'sms')
  static const LoginResponseChannelEnum sms = _$loginResponseChannelEnum_sms;
  @BuiltValueEnumConst(wireName: r'email')
  static const LoginResponseChannelEnum email = _$loginResponseChannelEnum_email;
  @BuiltValueEnumConst(wireName: r'whatsapp')
  static const LoginResponseChannelEnum whatsapp = _$loginResponseChannelEnum_whatsapp;

  static Serializer<LoginResponseChannelEnum> get serializer => _$loginResponseChannelEnumSerializer;

  const LoginResponseChannelEnum._(String name): super(name);

  static BuiltSet<LoginResponseChannelEnum> get values => _$loginResponseChannelEnumValues;
  static LoginResponseChannelEnum valueOf(String name) => _$loginResponseChannelEnumValueOf(name);
}

