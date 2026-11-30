//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'body_select_payment_method_cart_checkout_payment_methods_post.g.dart';

/// BodySelectPaymentMethodCartCheckoutPaymentMethodsPost
///
/// Properties:
/// * [paymentId] 
/// * [paymentOption] 
@BuiltValue()
abstract class BodySelectPaymentMethodCartCheckoutPaymentMethodsPost implements Built<BodySelectPaymentMethodCartCheckoutPaymentMethodsPost, BodySelectPaymentMethodCartCheckoutPaymentMethodsPostBuilder> {
  @BuiltValueField(wireName: r'payment_id')
  int get paymentId;

  @BuiltValueField(wireName: r'payment_option')
  JsonObject? get paymentOption;

  BodySelectPaymentMethodCartCheckoutPaymentMethodsPost._();

  factory BodySelectPaymentMethodCartCheckoutPaymentMethodsPost([void updates(BodySelectPaymentMethodCartCheckoutPaymentMethodsPostBuilder b)]) = _$BodySelectPaymentMethodCartCheckoutPaymentMethodsPost;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BodySelectPaymentMethodCartCheckoutPaymentMethodsPostBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BodySelectPaymentMethodCartCheckoutPaymentMethodsPost> get serializer => _$BodySelectPaymentMethodCartCheckoutPaymentMethodsPostSerializer();
}

class _$BodySelectPaymentMethodCartCheckoutPaymentMethodsPostSerializer implements PrimitiveSerializer<BodySelectPaymentMethodCartCheckoutPaymentMethodsPost> {
  @override
  final Iterable<Type> types = const [BodySelectPaymentMethodCartCheckoutPaymentMethodsPost, _$BodySelectPaymentMethodCartCheckoutPaymentMethodsPost];

  @override
  final String wireName = r'BodySelectPaymentMethodCartCheckoutPaymentMethodsPost';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BodySelectPaymentMethodCartCheckoutPaymentMethodsPost object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'payment_id';
    yield serializers.serialize(
      object.paymentId,
      specifiedType: const FullType(int),
    );
    if (object.paymentOption != null) {
      yield r'payment_option';
      yield serializers.serialize(
        object.paymentOption,
        specifiedType: const FullType.nullable(JsonObject),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    BodySelectPaymentMethodCartCheckoutPaymentMethodsPost object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BodySelectPaymentMethodCartCheckoutPaymentMethodsPostBuilder result,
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
        case r'payment_option':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
          result.paymentOption = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BodySelectPaymentMethodCartCheckoutPaymentMethodsPost deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BodySelectPaymentMethodCartCheckoutPaymentMethodsPostBuilder();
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

