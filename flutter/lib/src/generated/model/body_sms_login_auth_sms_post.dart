//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'body_sms_login_auth_sms_post.g.dart';

/// BodySmsLoginAuthSmsPost
///
/// Properties:
/// * [countryCode] 
/// * [mobileNumber] 
/// * [resend] 
@BuiltValue()
abstract class BodySmsLoginAuthSmsPost implements Built<BodySmsLoginAuthSmsPost, BodySmsLoginAuthSmsPostBuilder> {
  @BuiltValueField(wireName: r'country_code')
  String get countryCode;

  @BuiltValueField(wireName: r'mobile_number')
  String get mobileNumber;

  @BuiltValueField(wireName: r'resend')
  bool? get resend;

  BodySmsLoginAuthSmsPost._();

  factory BodySmsLoginAuthSmsPost([void updates(BodySmsLoginAuthSmsPostBuilder b)]) = _$BodySmsLoginAuthSmsPost;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BodySmsLoginAuthSmsPostBuilder b) => b
      ..resend = false;

  @BuiltValueSerializer(custom: true)
  static Serializer<BodySmsLoginAuthSmsPost> get serializer => _$BodySmsLoginAuthSmsPostSerializer();
}

class _$BodySmsLoginAuthSmsPostSerializer implements PrimitiveSerializer<BodySmsLoginAuthSmsPost> {
  @override
  final Iterable<Type> types = const [BodySmsLoginAuthSmsPost, _$BodySmsLoginAuthSmsPost];

  @override
  final String wireName = r'BodySmsLoginAuthSmsPost';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BodySmsLoginAuthSmsPost object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'country_code';
    yield serializers.serialize(
      object.countryCode,
      specifiedType: const FullType(String),
    );
    yield r'mobile_number';
    yield serializers.serialize(
      object.mobileNumber,
      specifiedType: const FullType(String),
    );
    if (object.resend != null) {
      yield r'resend';
      yield serializers.serialize(
        object.resend,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    BodySmsLoginAuthSmsPost object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BodySmsLoginAuthSmsPostBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'country_code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.countryCode = valueDes;
          break;
        case r'mobile_number':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.mobileNumber = valueDes;
          break;
        case r'resend':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.resend = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BodySmsLoginAuthSmsPost deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BodySmsLoginAuthSmsPostBuilder();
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

