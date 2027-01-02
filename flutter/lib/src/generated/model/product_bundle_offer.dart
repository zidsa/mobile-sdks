//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:zid_mobile_sdks/src/generated/model/volume_discount_tier.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'product_bundle_offer.g.dart';

/// ProductBundleOffer
///
/// Properties:
/// * [discountAmount] 
/// * [discountPercentage] 
/// * [id] 
/// * [name] 
/// * [priceAfterDiscount] 
/// * [priceAfterDiscountString] 
/// * [tiers] 
@BuiltValue()
abstract class ProductBundleOffer implements Built<ProductBundleOffer, ProductBundleOfferBuilder> {
  @BuiltValueField(wireName: r'discount_amount')
  num get discountAmount;

  @BuiltValueField(wireName: r'discount_percentage')
  num get discountPercentage;

  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'price_after_discount')
  num get priceAfterDiscount;

  @BuiltValueField(wireName: r'price_after_discount_string')
  String get priceAfterDiscountString;

  @BuiltValueField(wireName: r'tiers')
  BuiltList<VolumeDiscountTier>? get tiers;

  ProductBundleOffer._();

  factory ProductBundleOffer([void updates(ProductBundleOfferBuilder b)]) = _$ProductBundleOffer;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ProductBundleOfferBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ProductBundleOffer> get serializer => _$ProductBundleOfferSerializer();
}

class _$ProductBundleOfferSerializer implements PrimitiveSerializer<ProductBundleOffer> {
  @override
  final Iterable<Type> types = const [ProductBundleOffer, _$ProductBundleOffer];

  @override
  final String wireName = r'ProductBundleOffer';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ProductBundleOffer object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'discount_amount';
    yield serializers.serialize(
      object.discountAmount,
      specifiedType: const FullType(num),
    );
    yield r'discount_percentage';
    yield serializers.serialize(
      object.discountPercentage,
      specifiedType: const FullType(num),
    );
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    yield r'price_after_discount';
    yield serializers.serialize(
      object.priceAfterDiscount,
      specifiedType: const FullType(num),
    );
    yield r'price_after_discount_string';
    yield serializers.serialize(
      object.priceAfterDiscountString,
      specifiedType: const FullType(String),
    );
    if (object.tiers != null) {
      yield r'tiers';
      yield serializers.serialize(
        object.tiers,
        specifiedType: const FullType.nullable(BuiltList, [FullType(VolumeDiscountTier)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ProductBundleOffer object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ProductBundleOfferBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'discount_amount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.discountAmount = valueDes;
          break;
        case r'discount_percentage':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.discountPercentage = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'price_after_discount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.priceAfterDiscount = valueDes;
          break;
        case r'price_after_discount_string':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.priceAfterDiscountString = valueDes;
          break;
        case r'tiers':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(VolumeDiscountTier)]),
          ) as BuiltList<VolumeDiscountTier>?;
          if (valueDes == null) continue;
          result.tiers.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ProductBundleOffer deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ProductBundleOfferBuilder();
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

