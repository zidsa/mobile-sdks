//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'body_verify_sms_login_auth_sms_verify_post.g.dart';

/// BodyVerifySmsLoginAuthSmsVerifyPost
///
/// Properties:
/// * [code] 
/// * [countryCode] 
/// * [isNewsletterSubscriber] 
/// * [mobileNumber] 
@BuiltValue()
abstract class BodyVerifySmsLoginAuthSmsVerifyPost implements Built<BodyVerifySmsLoginAuthSmsVerifyPost, BodyVerifySmsLoginAuthSmsVerifyPostBuilder> {
  @BuiltValueField(wireName: r'code')
  String get code;

  @BuiltValueField(wireName: r'country_code')
  String? get countryCode;

  @BuiltValueField(wireName: r'is_newsletter_subscriber')
  bool? get isNewsletterSubscriber;

  @BuiltValueField(wireName: r'mobile_number')
  String get mobileNumber;

  BodyVerifySmsLoginAuthSmsVerifyPost._();

  factory BodyVerifySmsLoginAuthSmsVerifyPost([void updates(BodyVerifySmsLoginAuthSmsVerifyPostBuilder b)]) = _$BodyVerifySmsLoginAuthSmsVerifyPost;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BodyVerifySmsLoginAuthSmsVerifyPostBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BodyVerifySmsLoginAuthSmsVerifyPost> get serializer => _$BodyVerifySmsLoginAuthSmsVerifyPostSerializer();
}

class _$BodyVerifySmsLoginAuthSmsVerifyPostSerializer implements PrimitiveSerializer<BodyVerifySmsLoginAuthSmsVerifyPost> {
  @override
  final Iterable<Type> types = const [BodyVerifySmsLoginAuthSmsVerifyPost, _$BodyVerifySmsLoginAuthSmsVerifyPost];

  @override
  final String wireName = r'BodyVerifySmsLoginAuthSmsVerifyPost';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BodyVerifySmsLoginAuthSmsVerifyPost object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'code';
    yield serializers.serialize(
      object.code,
      specifiedType: const FullType(String),
    );
    if (object.countryCode != null) {
      yield r'country_code';
      yield serializers.serialize(
        object.countryCode,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.isNewsletterSubscriber != null) {
      yield r'is_newsletter_subscriber';
      yield serializers.serialize(
        object.isNewsletterSubscriber,
        specifiedType: const FullType.nullable(bool),
      );
    }
    yield r'mobile_number';
    yield serializers.serialize(
      object.mobileNumber,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BodyVerifySmsLoginAuthSmsVerifyPost object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BodyVerifySmsLoginAuthSmsVerifyPostBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.code = valueDes;
          break;
        case r'country_code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.countryCode = valueDes;
          break;
        case r'is_newsletter_subscriber':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isNewsletterSubscriber = valueDes;
          break;
        case r'mobile_number':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.mobileNumber = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BodyVerifySmsLoginAuthSmsVerifyPost deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BodyVerifySmsLoginAuthSmsVerifyPostBuilder();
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

