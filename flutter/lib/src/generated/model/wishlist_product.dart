//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/brand.dart';
import 'package:built_collection/built_collection.dart';
import 'package:zid_mobile_sdks/src/generated/model/product_image.dart';
import 'package:built_value/json_object.dart';
import 'package:zid_mobile_sdks/src/generated/model/product_structure.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'wishlist_product.g.dart';

/// WishlistProduct
///
/// Properties:
/// * [addedAt] 
/// * [badge] 
/// * [barcode] - Barcode
/// * [brand] 
/// * [brandName] 
/// * [createdAt] - Creation timestamp
/// * [currency] - Currency code (e.g., SAR)
/// * [currencySymbol] - Currency symbol
/// * [discountPercentage] 
/// * [displayOrder] 
/// * [effectivePrice] 
/// * [formattedPrice] - Formatted price with currency
/// * [formattedSalePrice] 
/// * [hasOptions] 
/// * [id] - Unique identifier for the product
/// * [images] - List of product images
/// * [inStock] 
/// * [isInfinite] - Whether the product has infinite stock
/// * [isTaxable] - Whether the product is taxable
/// * [mainImage] 
/// * [name] - Product name
/// * [price] - Original product price
/// * [productClass] 
/// * [quantity] 
/// * [salePrice] 
/// * [shippingBadges] 
/// * [sku] - Stock keeping unit
/// * [slug] - URL slug
/// * [structure] 
/// * [updatedAt] - Last update timestamp
@BuiltValue()
abstract class WishlistProduct implements Built<WishlistProduct, WishlistProductBuilder> {
  @BuiltValueField(wireName: r'added_at')
  String? get addedAt;

  @BuiltValueField(wireName: r'badge')
  JsonObject? get badge;

  /// Barcode
  @BuiltValueField(wireName: r'barcode')
  String get barcode;

  @BuiltValueField(wireName: r'brand')
  Brand? get brand;

  @BuiltValueField(wireName: r'brand_name')
  String? get brandName;

  /// Creation timestamp
  @BuiltValueField(wireName: r'created_at')
  DateTime get createdAt;

  /// Currency code (e.g., SAR)
  @BuiltValueField(wireName: r'currency')
  String get currency;

  /// Currency symbol
  @BuiltValueField(wireName: r'currency_symbol')
  String get currencySymbol;

  @BuiltValueField(wireName: r'discount_percentage')
  int get discountPercentage;

  @BuiltValueField(wireName: r'display_order')
  int? get displayOrder;

  @BuiltValueField(wireName: r'effective_price')
  num get effectivePrice;

  /// Formatted price with currency
  @BuiltValueField(wireName: r'formatted_price')
  String get formattedPrice;

  @BuiltValueField(wireName: r'formatted_sale_price')
  String? get formattedSalePrice;

  @BuiltValueField(wireName: r'has_options')
  bool get hasOptions;

  /// Unique identifier for the product
  @BuiltValueField(wireName: r'id')
  String get id;

  /// List of product images
  @BuiltValueField(wireName: r'images')
  BuiltList<ProductImage>? get images;

  @BuiltValueField(wireName: r'in_stock')
  bool get inStock;

  /// Whether the product has infinite stock
  @BuiltValueField(wireName: r'is_infinite')
  bool get isInfinite;

  /// Whether the product is taxable
  @BuiltValueField(wireName: r'is_taxable')
  bool get isTaxable;

  @BuiltValueField(wireName: r'main_image')
  ProductImage? get mainImage;

  /// Product name
  @BuiltValueField(wireName: r'name')
  String get name;

  /// Original product price
  @BuiltValueField(wireName: r'price')
  num get price;

  @BuiltValueField(wireName: r'product_class')
  JsonObject? get productClass;

  @BuiltValueField(wireName: r'quantity')
  int? get quantity;

  @BuiltValueField(wireName: r'sale_price')
  num? get salePrice;

  @BuiltValueField(wireName: r'shipping_badges')
  BuiltList<BuiltMap<String, JsonObject?>>? get shippingBadges;

  /// Stock keeping unit
  @BuiltValueField(wireName: r'sku')
  String get sku;

  /// URL slug
  @BuiltValueField(wireName: r'slug')
  String get slug;

  @BuiltValueField(wireName: r'structure')
  ProductStructure get structure;
  // enum structureEnum {  standalone,  parent,  child,  };

  /// Last update timestamp
  @BuiltValueField(wireName: r'updated_at')
  DateTime get updatedAt;

  WishlistProduct._();

  factory WishlistProduct([void updates(WishlistProductBuilder b)]) = _$WishlistProduct;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(WishlistProductBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<WishlistProduct> get serializer => _$WishlistProductSerializer();
}

class _$WishlistProductSerializer implements PrimitiveSerializer<WishlistProduct> {
  @override
  final Iterable<Type> types = const [WishlistProduct, _$WishlistProduct];

  @override
  final String wireName = r'WishlistProduct';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    WishlistProduct object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.addedAt != null) {
      yield r'added_at';
      yield serializers.serialize(
        object.addedAt,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.badge != null) {
      yield r'badge';
      yield serializers.serialize(
        object.badge,
        specifiedType: const FullType.nullable(JsonObject),
      );
    }
    yield r'barcode';
    yield serializers.serialize(
      object.barcode,
      specifiedType: const FullType(String),
    );
    if (object.brand != null) {
      yield r'brand';
      yield serializers.serialize(
        object.brand,
        specifiedType: const FullType(Brand),
      );
    }
    yield r'brand_name';
    yield object.brandName == null ? null : serializers.serialize(
      object.brandName,
      specifiedType: const FullType.nullable(String),
    );
    yield r'created_at';
    yield serializers.serialize(
      object.createdAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'currency';
    yield serializers.serialize(
      object.currency,
      specifiedType: const FullType(String),
    );
    yield r'currency_symbol';
    yield serializers.serialize(
      object.currencySymbol,
      specifiedType: const FullType(String),
    );
    yield r'discount_percentage';
    yield serializers.serialize(
      object.discountPercentage,
      specifiedType: const FullType(int),
    );
    if (object.displayOrder != null) {
      yield r'display_order';
      yield serializers.serialize(
        object.displayOrder,
        specifiedType: const FullType.nullable(int),
      );
    }
    yield r'effective_price';
    yield serializers.serialize(
      object.effectivePrice,
      specifiedType: const FullType(num),
    );
    yield r'formatted_price';
    yield serializers.serialize(
      object.formattedPrice,
      specifiedType: const FullType(String),
    );
    if (object.formattedSalePrice != null) {
      yield r'formatted_sale_price';
      yield serializers.serialize(
        object.formattedSalePrice,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'has_options';
    yield serializers.serialize(
      object.hasOptions,
      specifiedType: const FullType(bool),
    );
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    if (object.images != null) {
      yield r'images';
      yield serializers.serialize(
        object.images,
        specifiedType: const FullType(BuiltList, [FullType(ProductImage)]),
      );
    }
    yield r'in_stock';
    yield serializers.serialize(
      object.inStock,
      specifiedType: const FullType(bool),
    );
    yield r'is_infinite';
    yield serializers.serialize(
      object.isInfinite,
      specifiedType: const FullType(bool),
    );
    yield r'is_taxable';
    yield serializers.serialize(
      object.isTaxable,
      specifiedType: const FullType(bool),
    );
    if (object.mainImage != null) {
      yield r'main_image';
      yield serializers.serialize(
        object.mainImage,
        specifiedType: const FullType(ProductImage),
      );
    }
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    yield r'price';
    yield serializers.serialize(
      object.price,
      specifiedType: const FullType(num),
    );
    if (object.productClass != null) {
      yield r'product_class';
      yield serializers.serialize(
        object.productClass,
        specifiedType: const FullType.nullable(JsonObject),
      );
    }
    if (object.quantity != null) {
      yield r'quantity';
      yield serializers.serialize(
        object.quantity,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.salePrice != null) {
      yield r'sale_price';
      yield serializers.serialize(
        object.salePrice,
        specifiedType: const FullType.nullable(num),
      );
    }
    if (object.shippingBadges != null) {
      yield r'shipping_badges';
      yield serializers.serialize(
        object.shippingBadges,
        specifiedType: const FullType(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
      );
    }
    yield r'sku';
    yield serializers.serialize(
      object.sku,
      specifiedType: const FullType(String),
    );
    yield r'slug';
    yield serializers.serialize(
      object.slug,
      specifiedType: const FullType(String),
    );
    yield r'structure';
    yield serializers.serialize(
      object.structure,
      specifiedType: const FullType(ProductStructure),
    );
    yield r'updated_at';
    yield serializers.serialize(
      object.updatedAt,
      specifiedType: const FullType(DateTime),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    WishlistProduct object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required WishlistProductBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'added_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.addedAt = valueDes;
          break;
        case r'badge':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
          result.badge = valueDes;
          break;
        case r'barcode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.barcode = valueDes;
          break;
        case r'brand':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Brand),
          ) as Brand;
          result.brand.replace(valueDes);
          break;
        case r'brand_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.brandName = valueDes;
          break;
        case r'created_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.createdAt = valueDes;
          break;
        case r'currency':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.currency = valueDes;
          break;
        case r'currency_symbol':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.currencySymbol = valueDes;
          break;
        case r'discount_percentage':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.discountPercentage = valueDes;
          break;
        case r'display_order':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.displayOrder = valueDes;
          break;
        case r'effective_price':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.effectivePrice = valueDes;
          break;
        case r'formatted_price':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.formattedPrice = valueDes;
          break;
        case r'formatted_sale_price':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.formattedSalePrice = valueDes;
          break;
        case r'has_options':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.hasOptions = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'images':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(ProductImage)]),
          ) as BuiltList<ProductImage>;
          result.images.replace(valueDes);
          break;
        case r'in_stock':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.inStock = valueDes;
          break;
        case r'is_infinite':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isInfinite = valueDes;
          break;
        case r'is_taxable':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isTaxable = valueDes;
          break;
        case r'main_image':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ProductImage),
          ) as ProductImage;
          result.mainImage.replace(valueDes);
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'price':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.price = valueDes;
          break;
        case r'product_class':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
          result.productClass = valueDes;
          break;
        case r'quantity':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.quantity = valueDes;
          break;
        case r'sale_price':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.salePrice = valueDes;
          break;
        case r'shipping_badges':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
          ) as BuiltList<BuiltMap<String, JsonObject?>>;
          result.shippingBadges.replace(valueDes);
          break;
        case r'sku':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.sku = valueDes;
          break;
        case r'slug':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.slug = valueDes;
          break;
        case r'structure':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ProductStructure),
          ) as ProductStructure;
          result.structure = valueDes;
          break;
        case r'updated_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.updatedAt = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  WishlistProduct deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = WishlistProductBuilder();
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

