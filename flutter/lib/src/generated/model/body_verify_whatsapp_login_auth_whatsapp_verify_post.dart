//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'body_verify_whatsapp_login_auth_whatsapp_verify_post.g.dart';

/// BodyVerifyWhatsappLoginAuthWhatsappVerifyPost
///
/// Properties:
/// * [code] 
/// * [countryCode] 
/// * [isNewsletterSubscriber] 
/// * [mobileNumber] 
@BuiltValue()
abstract class BodyVerifyWhatsappLoginAuthWhatsappVerifyPost implements Built<BodyVerifyWhatsappLoginAuthWhatsappVerifyPost, BodyVerifyWhatsappLoginAuthWhatsappVerifyPostBuilder> {
  @BuiltValueField(wireName: r'code')
  String get code;

  @BuiltValueField(wireName: r'country_code')
  String? get countryCode;

  @BuiltValueField(wireName: r'is_newsletter_subscriber')
  bool? get isNewsletterSubscriber;

  @BuiltValueField(wireName: r'mobile_number')
  String get mobileNumber;

  BodyVerifyWhatsappLoginAuthWhatsappVerifyPost._();

  factory BodyVerifyWhatsappLoginAuthWhatsappVerifyPost([void updates(BodyVerifyWhatsappLoginAuthWhatsappVerifyPostBuilder b)]) = _$BodyVerifyWhatsappLoginAuthWhatsappVerifyPost;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BodyVerifyWhatsappLoginAuthWhatsappVerifyPostBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BodyVerifyWhatsappLoginAuthWhatsappVerifyPost> get serializer => _$BodyVerifyWhatsappLoginAuthWhatsappVerifyPostSerializer();
}

class _$BodyVerifyWhatsappLoginAuthWhatsappVerifyPostSerializer implements PrimitiveSerializer<BodyVerifyWhatsappLoginAuthWhatsappVerifyPost> {
  @override
  final Iterable<Type> types = const [BodyVerifyWhatsappLoginAuthWhatsappVerifyPost, _$BodyVerifyWhatsappLoginAuthWhatsappVerifyPost];

  @override
  final String wireName = r'BodyVerifyWhatsappLoginAuthWhatsappVerifyPost';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BodyVerifyWhatsappLoginAuthWhatsappVerifyPost object, {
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
    BodyVerifyWhatsappLoginAuthWhatsappVerifyPost object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BodyVerifyWhatsappLoginAuthWhatsappVerifyPostBuilder result,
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
  BodyVerifyWhatsappLoginAuthWhatsappVerifyPost deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BodyVerifyWhatsappLoginAuthWhatsappVerifyPostBuilder();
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

