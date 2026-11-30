//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'body_set_payment_method_quick_checkout_payment_methods_post.g.dart';

/// BodySetPaymentMethodQuickCheckoutPaymentMethodsPost
///
/// Properties:
/// * [paymentId] 
@BuiltValue()
abstract class BodySetPaymentMethodQuickCheckoutPaymentMethodsPost implements Built<BodySetPaymentMethodQuickCheckoutPaymentMethodsPost, BodySetPaymentMethodQuickCheckoutPaymentMethodsPostBuilder> {
  @BuiltValueField(wireName: r'payment_id')
  int get paymentId;

  BodySetPaymentMethodQuickCheckoutPaymentMethodsPost._();

  factory BodySetPaymentMethodQuickCheckoutPaymentMethodsPost([void updates(BodySetPaymentMethodQuickCheckoutPaymentMethodsPostBuilder b)]) = _$BodySetPaymentMethodQuickCheckoutPaymentMethodsPost;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BodySetPaymentMethodQuickCheckoutPaymentMethodsPostBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BodySetPaymentMethodQuickCheckoutPaymentMethodsPost> get serializer => _$BodySetPaymentMethodQuickCheckoutPaymentMethodsPostSerializer();
}

class _$BodySetPaymentMethodQuickCheckoutPaymentMethodsPostSerializer implements PrimitiveSerializer<BodySetPaymentMethodQuickCheckoutPaymentMethodsPost> {
  @override
  final Iterable<Type> types = const [BodySetPaymentMethodQuickCheckoutPaymentMethodsPost, _$BodySetPaymentMethodQuickCheckoutPaymentMethodsPost];

  @override
  final String wireName = r'BodySetPaymentMethodQuickCheckoutPaymentMethodsPost';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BodySetPaymentMethodQuickCheckoutPaymentMethodsPost object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'payment_id';
    yield serializers.serialize(
      object.paymentId,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BodySetPaymentMethodQuickCheckoutPaymentMethodsPost object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BodySetPaymentMethodQuickCheckoutPaymentMethodsPostBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'payment_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.paymentId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BodySetPaymentMethodQuickCheckoutPaymentMethodsPost deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BodySetPaymentMethodQuickCheckoutPaymentMethodsPostBuilder();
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

