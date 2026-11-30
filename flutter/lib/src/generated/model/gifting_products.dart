//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:zid_mobile_sdks/src/generated/model/gifting_product.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'gifting_products.g.dart';

/// GiftingProducts
///
/// Properties:
/// * [products] 
@BuiltValue()
abstract class GiftingProducts implements Built<GiftingProducts, GiftingProductsBuilder> {
  @BuiltValueField(wireName: r'products')
  BuiltList<GiftingProduct>? get products;

  GiftingProducts._();

  factory GiftingProducts([void updates(GiftingProductsBuilder b)]) = _$GiftingProducts;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(GiftingProductsBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<GiftingProducts> get serializer => _$GiftingProductsSerializer();
}

class _$GiftingProductsSerializer implements PrimitiveSerializer<GiftingProducts> {
  @override
  final Iterable<Type> types = const [GiftingProducts, _$GiftingProducts];

  @override
  final String wireName = r'GiftingProducts';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    GiftingProducts object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.products != null) {
      yield r'products';
      yield serializers.serialize(
        object.products,
        specifiedType: const FullType(BuiltList, [FullType(GiftingProduct)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    GiftingProducts object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required GiftingProductsBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'products':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(GiftingProduct)]),
          ) as BuiltList<GiftingProduct>;
          result.products.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  GiftingProducts deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GiftingProductsBuilder();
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

