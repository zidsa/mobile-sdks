//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/short_cart_product.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'cart_item_response.g.dart';

/// CartItemResponse
///
/// Properties:
/// * [cartItemsQuantity] 
/// * [item] 
@BuiltValue()
abstract class CartItemResponse implements Built<CartItemResponse, CartItemResponseBuilder> {
  @BuiltValueField(wireName: r'cart_items_quantity')
  int get cartItemsQuantity;

  @BuiltValueField(wireName: r'item')
  ShortCartProduct? get item;

  CartItemResponse._();

  factory CartItemResponse([void updates(CartItemResponseBuilder b)]) = _$CartItemResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CartItemResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CartItemResponse> get serializer => _$CartItemResponseSerializer();
}

class _$CartItemResponseSerializer implements PrimitiveSerializer<CartItemResponse> {
  @override
  final Iterable<Type> types = const [CartItemResponse, _$CartItemResponse];

  @override
  final String wireName = r'CartItemResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CartItemResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'cart_items_quantity';
    yield serializers.serialize(
      object.cartItemsQuantity,
      specifiedType: const FullType(int),
    );
    if (object.item != null) {
      yield r'item';
      yield serializers.serialize(
        object.item,
        specifiedType: const FullType(ShortCartProduct),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    CartItemResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CartItemResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'cart_items_quantity':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.cartItemsQuantity = valueDes;
          break;
        case r'item':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ShortCartProduct),
          ) as ShortCartProduct;
          result.item.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CartItemResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CartItemResponseBuilder();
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

