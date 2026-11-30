//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'body_email_login_auth_email_post.g.dart';

/// BodyEmailLoginAuthEmailPost
///
/// Properties:
/// * [email] 
/// * [resend] 
@BuiltValue()
abstract class BodyEmailLoginAuthEmailPost implements Built<BodyEmailLoginAuthEmailPost, BodyEmailLoginAuthEmailPostBuilder> {
  @BuiltValueField(wireName: r'email')
  String get email;

  @BuiltValueField(wireName: r'resend')
  bool? get resend;

  BodyEmailLoginAuthEmailPost._();

  factory BodyEmailLoginAuthEmailPost([void updates(BodyEmailLoginAuthEmailPostBuilder b)]) = _$BodyEmailLoginAuthEmailPost;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BodyEmailLoginAuthEmailPostBuilder b) => b
      ..resend = false;

  @BuiltValueSerializer(custom: true)
  static Serializer<BodyEmailLoginAuthEmailPost> get serializer => _$BodyEmailLoginAuthEmailPostSerializer();
}

class _$BodyEmailLoginAuthEmailPostSerializer implements PrimitiveSerializer<BodyEmailLoginAuthEmailPost> {
  @override
  final Iterable<Type> types = const [BodyEmailLoginAuthEmailPost, _$BodyEmailLoginAuthEmailPost];

  @override
  final String wireName = r'BodyEmailLoginAuthEmailPost';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BodyEmailLoginAuthEmailPost object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'email';
    yield serializers.serialize(
      object.email,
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
    BodyEmailLoginAuthEmailPost object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BodyEmailLoginAuthEmailPostBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'email':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.email = valueDes;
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
  BodyEmailLoginAuthEmailPost deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BodyEmailLoginAuthEmailPostBuilder();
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

