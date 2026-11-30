//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'body_set_shipping_method_quick_checkout_shipping_methods_post.g.dart';

/// BodySetShippingMethodQuickCheckoutShippingMethodsPost
///
/// Properties:
/// * [courierBranchIdentifier] 
/// * [shippingMethodId] 
@BuiltValue()
abstract class BodySetShippingMethodQuickCheckoutShippingMethodsPost implements Built<BodySetShippingMethodQuickCheckoutShippingMethodsPost, BodySetShippingMethodQuickCheckoutShippingMethodsPostBuilder> {
  @BuiltValueField(wireName: r'courier_branch_identifier')
  String? get courierBranchIdentifier;

  @BuiltValueField(wireName: r'shipping_method_id')
  int get shippingMethodId;

  BodySetShippingMethodQuickCheckoutShippingMethodsPost._();

  factory BodySetShippingMethodQuickCheckoutShippingMethodsPost([void updates(BodySetShippingMethodQuickCheckoutShippingMethodsPostBuilder b)]) = _$BodySetShippingMethodQuickCheckoutShippingMethodsPost;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BodySetShippingMethodQuickCheckoutShippingMethodsPostBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BodySetShippingMethodQuickCheckoutShippingMethodsPost> get serializer => _$BodySetShippingMethodQuickCheckoutShippingMethodsPostSerializer();
}

class _$BodySetShippingMethodQuickCheckoutShippingMethodsPostSerializer implements PrimitiveSerializer<BodySetShippingMethodQuickCheckoutShippingMethodsPost> {
  @override
  final Iterable<Type> types = const [BodySetShippingMethodQuickCheckoutShippingMethodsPost, _$BodySetShippingMethodQuickCheckoutShippingMethodsPost];

  @override
  final String wireName = r'BodySetShippingMethodQuickCheckoutShippingMethodsPost';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BodySetShippingMethodQuickCheckoutShippingMethodsPost object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.courierBranchIdentifier != null) {
      yield r'courier_branch_identifier';
      yield serializers.serialize(
        object.courierBranchIdentifier,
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
    BodySetShippingMethodQuickCheckoutShippingMethodsPost object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BodySetShippingMethodQuickCheckoutShippingMethodsPostBuilder result,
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
  BodySetShippingMethodQuickCheckoutShippingMethodsPost deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BodySetShippingMethodQuickCheckoutShippingMethodsPostBuilder();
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

