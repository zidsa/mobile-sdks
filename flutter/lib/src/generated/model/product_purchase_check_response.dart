//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'product_purchase_check_response.g.dart';

/// ProductPurchaseCheckResponse
///
/// Properties:
/// * [boughtThisItem] 
/// * [productId] 
@BuiltValue()
abstract class ProductPurchaseCheckResponse implements Built<ProductPurchaseCheckResponse, ProductPurchaseCheckResponseBuilder> {
  @BuiltValueField(wireName: r'bought_this_item')
  bool get boughtThisItem;

  @BuiltValueField(wireName: r'product_id')
  String get productId;

  ProductPurchaseCheckResponse._();

  factory ProductPurchaseCheckResponse([void updates(ProductPurchaseCheckResponseBuilder b)]) = _$ProductPurchaseCheckResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ProductPurchaseCheckResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ProductPurchaseCheckResponse> get serializer => _$ProductPurchaseCheckResponseSerializer();
}

class _$ProductPurchaseCheckResponseSerializer implements PrimitiveSerializer<ProductPurchaseCheckResponse> {
  @override
  final Iterable<Type> types = const [ProductPurchaseCheckResponse, _$ProductPurchaseCheckResponse];

  @override
  final String wireName = r'ProductPurchaseCheckResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ProductPurchaseCheckResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'bought_this_item';
    yield serializers.serialize(
      object.boughtThisItem,
      specifiedType: const FullType(bool),
    );
    yield r'product_id';
    yield serializers.serialize(
      object.productId,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ProductPurchaseCheckResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ProductPurchaseCheckResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'bought_this_item':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.boughtThisItem = valueDes;
          break;
        case r'product_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.productId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ProductPurchaseCheckResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ProductPurchaseCheckResponseBuilder();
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

