//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'body_verify_email_login_auth_email_verify_post.g.dart';

/// BodyVerifyEmailLoginAuthEmailVerifyPost
///
/// Properties:
/// * [code] 
/// * [email] 
/// * [isNewsletterSubscriber] 
@BuiltValue()
abstract class BodyVerifyEmailLoginAuthEmailVerifyPost implements Built<BodyVerifyEmailLoginAuthEmailVerifyPost, BodyVerifyEmailLoginAuthEmailVerifyPostBuilder> {
  @BuiltValueField(wireName: r'code')
  String get code;

  @BuiltValueField(wireName: r'email')
  String get email;

  @BuiltValueField(wireName: r'is_newsletter_subscriber')
  bool? get isNewsletterSubscriber;

  BodyVerifyEmailLoginAuthEmailVerifyPost._();

  factory BodyVerifyEmailLoginAuthEmailVerifyPost([void updates(BodyVerifyEmailLoginAuthEmailVerifyPostBuilder b)]) = _$BodyVerifyEmailLoginAuthEmailVerifyPost;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BodyVerifyEmailLoginAuthEmailVerifyPostBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BodyVerifyEmailLoginAuthEmailVerifyPost> get serializer => _$BodyVerifyEmailLoginAuthEmailVerifyPostSerializer();
}

class _$BodyVerifyEmailLoginAuthEmailVerifyPostSerializer implements PrimitiveSerializer<BodyVerifyEmailLoginAuthEmailVerifyPost> {
  @override
  final Iterable<Type> types = const [BodyVerifyEmailLoginAuthEmailVerifyPost, _$BodyVerifyEmailLoginAuthEmailVerifyPost];

  @override
  final String wireName = r'BodyVerifyEmailLoginAuthEmailVerifyPost';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BodyVerifyEmailLoginAuthEmailVerifyPost object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'code';
    yield serializers.serialize(
      object.code,
      specifiedType: const FullType(String),
    );
    yield r'email';
    yield serializers.serialize(
      object.email,
      specifiedType: const FullType(String),
    );
    if (object.isNewsletterSubscriber != null) {
      yield r'is_newsletter_subscriber';
      yield serializers.serialize(
        object.isNewsletterSubscriber,
        specifiedType: const FullType.nullable(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    BodyVerifyEmailLoginAuthEmailVerifyPost object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BodyVerifyEmailLoginAuthEmailVerifyPostBuilder result,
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
        case r'email':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.email = valueDes;
          break;
        case r'is_newsletter_subscriber':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isNewsletterSubscriber = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BodyVerifyEmailLoginAuthEmailVerifyPost deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BodyVerifyEmailLoginAuthEmailVerifyPostBuilder();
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

