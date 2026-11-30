//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'body_signup_store_availability_api_availability_notifications_post.g.dart';

/// BodySignupStoreAvailabilityApiAvailabilityNotificationsPost
///
/// Properties:
/// * [email] 
@BuiltValue()
abstract class BodySignupStoreAvailabilityApiAvailabilityNotificationsPost implements Built<BodySignupStoreAvailabilityApiAvailabilityNotificationsPost, BodySignupStoreAvailabilityApiAvailabilityNotificationsPostBuilder> {
  @BuiltValueField(wireName: r'email')
  String get email;

  BodySignupStoreAvailabilityApiAvailabilityNotificationsPost._();

  factory BodySignupStoreAvailabilityApiAvailabilityNotificationsPost([void updates(BodySignupStoreAvailabilityApiAvailabilityNotificationsPostBuilder b)]) = _$BodySignupStoreAvailabilityApiAvailabilityNotificationsPost;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BodySignupStoreAvailabilityApiAvailabilityNotificationsPostBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BodySignupStoreAvailabilityApiAvailabilityNotificationsPost> get serializer => _$BodySignupStoreAvailabilityApiAvailabilityNotificationsPostSerializer();
}

class _$BodySignupStoreAvailabilityApiAvailabilityNotificationsPostSerializer implements PrimitiveSerializer<BodySignupStoreAvailabilityApiAvailabilityNotificationsPost> {
  @override
  final Iterable<Type> types = const [BodySignupStoreAvailabilityApiAvailabilityNotificationsPost, _$BodySignupStoreAvailabilityApiAvailabilityNotificationsPost];

  @override
  final String wireName = r'BodySignupStoreAvailabilityApiAvailabilityNotificationsPost';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BodySignupStoreAvailabilityApiAvailabilityNotificationsPost object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'email';
    yield serializers.serialize(
      object.email,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BodySignupStoreAvailabilityApiAvailabilityNotificationsPost object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BodySignupStoreAvailabilityApiAvailabilityNotificationsPostBuilder result,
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
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BodySignupStoreAvailabilityApiAvailabilityNotificationsPost deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BodySignupStoreAvailabilityApiAvailabilityNotificationsPostBuilder();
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

