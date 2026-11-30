//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'body_select_shipping_method_cart_checkout_shipping_methods_post.g.dart';

/// BodySelectShippingMethodCartCheckoutShippingMethodsPost
///
/// Properties:
/// * [courierBranchIdentifier] 
/// * [selectedDeliveryDate] 
/// * [selectedDeliverySlot] 
/// * [shippingMethodId] 
@BuiltValue()
abstract class BodySelectShippingMethodCartCheckoutShippingMethodsPost implements Built<BodySelectShippingMethodCartCheckoutShippingMethodsPost, BodySelectShippingMethodCartCheckoutShippingMethodsPostBuilder> {
  @BuiltValueField(wireName: r'courier_branch_identifier')
  String? get courierBranchIdentifier;

  @BuiltValueField(wireName: r'selected_delivery_date')
  String? get selectedDeliveryDate;

  @BuiltValueField(wireName: r'selected_delivery_slot')
  String? get selectedDeliverySlot;

  @BuiltValueField(wireName: r'shipping_method_id')
  int get shippingMethodId;

  BodySelectShippingMethodCartCheckoutShippingMethodsPost._();

  factory BodySelectShippingMethodCartCheckoutShippingMethodsPost([void updates(BodySelectShippingMethodCartCheckoutShippingMethodsPostBuilder b)]) = _$BodySelectShippingMethodCartCheckoutShippingMethodsPost;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BodySelectShippingMethodCartCheckoutShippingMethodsPostBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BodySelectShippingMethodCartCheckoutShippingMethodsPost> get serializer => _$BodySelectShippingMethodCartCheckoutShippingMethodsPostSerializer();
}

class _$BodySelectShippingMethodCartCheckoutShippingMethodsPostSerializer implements PrimitiveSerializer<BodySelectShippingMethodCartCheckoutShippingMethodsPost> {
  @override
  final Iterable<Type> types = const [BodySelectShippingMethodCartCheckoutShippingMethodsPost, _$BodySelectShippingMethodCartCheckoutShippingMethodsPost];

  @override
  final String wireName = r'BodySelectShippingMethodCartCheckoutShippingMethodsPost';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BodySelectShippingMethodCartCheckoutShippingMethodsPost object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.courierBranchIdentifier != null) {
      yield r'courier_branch_identifier';
      yield serializers.serialize(
        object.courierBranchIdentifier,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.selectedDeliveryDate != null) {
      yield r'selected_delivery_date';
      yield serializers.serialize(
        object.selectedDeliveryDate,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.selectedDeliverySlot != null) {
      yield r'selected_delivery_slot';
      yield serializers.serialize(
        object.selectedDeliverySlot,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'shipping_method_id';
    yield serializers.serialize(
      object.shippingMethodId,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BodySelectShippingMethodCartCheckoutShippingMethodsPost object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BodySelectShippingMethodCartCheckoutShippingMethodsPostBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'courier_branch_identifier':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.courierBranchIdentifier = valueDes;
          break;
        case r'selected_delivery_date':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.selectedDeliveryDate = valueDes;
          break;
        case r'selected_delivery_slot':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.selectedDeliverySlot = valueDes;
          break;
        case r'shipping_method_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.shippingMethodId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BodySelectShippingMethodCartCheckoutShippingMethodsPost deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BodySelectShippingMethodCartCheckoutShippingMethodsPostBuilder();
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

