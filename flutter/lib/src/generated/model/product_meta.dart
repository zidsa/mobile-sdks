//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/product_bundle_offer.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'product_meta.g.dart';

/// ProductMeta
///
/// Properties:
/// * [bundleOffer] 
@BuiltValue()
abstract class ProductMeta implements Built<ProductMeta, ProductMetaBuilder> {
  @BuiltValueField(wireName: r'bundle_offer')
  ProductBundleOffer? get bundleOffer;

  ProductMeta._();

  factory ProductMeta([void updates(ProductMetaBuilder b)]) = _$ProductMeta;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ProductMetaBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ProductMeta> get serializer => _$ProductMetaSerializer();
}

class _$ProductMetaSerializer implements PrimitiveSerializer<ProductMeta> {
  @override
  final Iterable<Type> types = const [ProductMeta, _$ProductMeta];

  @override
  final String wireName = r'ProductMeta';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ProductMeta object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.bundleOffer != null) {
      yield r'bundle_offer';
      yield serializers.serialize(
        object.bundleOffer,
        specifiedType: const FullType(ProductBundleOffer),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ProductMeta object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ProductMetaBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'bundle_offer':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ProductBundleOffer),
          ) as ProductBundleOffer;
          result.bundleOffer.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ProductMeta deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ProductMetaBuilder();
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

