//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/custom_option_field.dart';
import 'package:zid_mobile_sdks/src/generated/model/product_weight.dart';
import 'package:zid_mobile_sdks/src/generated/model/brand.dart';
import 'package:zid_mobile_sdks/src/generated/model/preorder_campaign.dart';
import 'package:zid_mobile_sdks/src/generated/model/product_image.dart';
import 'package:zid_mobile_sdks/src/generated/model/stock_info.dart';
import 'package:zid_mobile_sdks/src/generated/model/variant_attribute.dart';
import 'package:zid_mobile_sdks/src/generated/model/products_models_category.dart';
import 'package:zid_mobile_sdks/src/generated/model/purchase_restrictions.dart';
import 'package:zid_mobile_sdks/src/generated/model/product_rating.dart';
import 'package:built_collection/built_collection.dart';
import 'package:zid_mobile_sdks/src/generated/model/meta_field.dart';
import 'package:zid_mobile_sdks/src/generated/model/product_video.dart';
import 'package:zid_mobile_sdks/src/generated/model/seo.dart';
import 'package:zid_mobile_sdks/src/generated/model/custom_user_input_field.dart';
import 'package:zid_mobile_sdks/src/generated/model/preorder_slot.dart';
import 'package:zid_mobile_sdks/src/generated/model/attribute.dart';
import 'package:zid_mobile_sdks/src/generated/model/preorder_stock_behavior.dart';
import 'package:zid_mobile_sdks/src/generated/model/group_product.dart';
import 'package:built_value/json_object.dart';
import 'package:zid_mobile_sdks/src/generated/model/product_structure.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'products_models_product.g.dart';

/// ProductsModelsProduct
///
/// Properties:
/// * [additionsPrice] 
/// * [attributes] 
/// * [badge] 
/// * [barcode] - Barcode
/// * [brand] 
/// * [brandName] 
/// * [canBePreordered] 
/// * [categories] - List of categories the product belongs to
/// * [createdAt] - Creation timestamp
/// * [currency] - Currency code (e.g., SAR)
/// * [currencySymbol] - Currency symbol
/// * [customInputFields] 
/// * [customOptionFields] 
/// * [customUserInputFields] 
/// * [defaultVariantId] 
/// * [description] 
/// * [discountPercentage] 
/// * [displayOrder] 
/// * [effectivePreorderCampaign] 
/// * [effectivePrice] 
/// * [formattedAdditionsPrice] 
/// * [formattedPrice] - Formatted price with currency
/// * [formattedSalePrice] 
/// * [groupProducts] 
/// * [hasFields] - Whether the product has custom fields
/// * [hasOptions] 
/// * [htmlUrl] - URL to the product page
/// * [id] - Unique identifier for the product
/// * [images] - List of product images
/// * [inStock] 
/// * [isInfinite] - Whether the product has infinite stock
/// * [isTaxable] - Whether the product is taxable
/// * [keywords] - Product keywords
/// * [mainImage] 
/// * [media] 
/// * [meta] 
/// * [metafields] 
/// * [name] - Product name
/// * [options] 
/// * [parentId] 
/// * [preorderCampaign] 
/// * [preorderSlot] 
/// * [preorderSlotsAvailable] 
/// * [preorderSlotsExhausted] 
/// * [preorderStockBehavior] 
/// * [price] - Original product price
/// * [productClass] 
/// * [purchaseRestrictions] - Purchase restrictions
/// * [quantity] 
/// * [rating] - Product rating information
/// * [relatedProducts] 
/// * [relatedProductsSettings] - Related products settings
/// * [relatedProductsTitle] 
/// * [requiresShipping] - Whether the product requires shipping
/// * [salePrice] 
/// * [selectedVariant] 
/// * [seo] 
/// * [shippingBadges] 
/// * [shortDescription] 
/// * [sku] - Stock keeping unit
/// * [slug] - URL slug
/// * [soldProductsCount] 
/// * [stocks] - Stock information across locations
/// * [structure] 
/// * [updatedAt] - Last update timestamp
/// * [variants] 
/// * [videos] - List of product videos
/// * [weight] 
@BuiltValue()
abstract class ProductsModelsProduct implements Built<ProductsModelsProduct, ProductsModelsProductBuilder> {
  @BuiltValueField(wireName: r'additions_price')
  num? get additionsPrice;

  @BuiltValueField(wireName: r'attributes')
  BuiltList<VariantAttribute>? get attributes;

  @BuiltValueField(wireName: r'badge')
  JsonObject? get badge;

  /// Barcode
  @BuiltValueField(wireName: r'barcode')
  String get barcode;

  @BuiltValueField(wireName: r'brand')
  Brand? get brand;

  @BuiltValueField(wireName: r'brand_name')
  String? get brandName;

  @BuiltValueField(wireName: r'can_be_preordered')
  bool get canBePreordered;

  /// List of categories the product belongs to
  @BuiltValueField(wireName: r'categories')
  BuiltList<ProductsModelsCategory>? get categories;

  /// Creation timestamp
  @BuiltValueField(wireName: r'created_at')
  DateTime get createdAt;

  /// Currency code (e.g., SAR)
  @BuiltValueField(wireName: r'currency')
  String get currency;

  /// Currency symbol
  @BuiltValueField(wireName: r'currency_symbol')
  String get currencySymbol;

  @BuiltValueField(wireName: r'custom_input_fields')
  BuiltList<JsonObject?> get customInputFields;

  @BuiltValueField(wireName: r'custom_option_fields')
  BuiltList<CustomOptionField>? get customOptionFields;

  @BuiltValueField(wireName: r'custom_user_input_fields')
  BuiltList<CustomUserInputField>? get customUserInputFields;

  @BuiltValueField(wireName: r'default_variant_id')
  String? get defaultVariantId;

  @BuiltValueField(wireName: r'description')
  String? get description;

  @BuiltValueField(wireName: r'discount_percentage')
  int get discountPercentage;

  @BuiltValueField(wireName: r'display_order')
  int? get displayOrder;

  @BuiltValueField(wireName: r'effective_preorder_campaign')
  PreorderCampaign? get effectivePreorderCampaign;

  @BuiltValueField(wireName: r'effective_price')
  num get effectivePrice;

  @BuiltValueField(wireName: r'formatted_additions_price')
  String? get formattedAdditionsPrice;

  /// Formatted price with currency
  @BuiltValueField(wireName: r'formatted_price')
  String get formattedPrice;

  @BuiltValueField(wireName: r'formatted_sale_price')
  String? get formattedSalePrice;

  @BuiltValueField(wireName: r'group_products')
  BuiltList<GroupProduct>? get groupProducts;

  /// Whether the product has custom fields
  @BuiltValueField(wireName: r'has_fields')
  bool get hasFields;

  @BuiltValueField(wireName: r'has_options')
  bool get hasOptions;

  /// URL to the product page
  @BuiltValueField(wireName: r'html_url')
  String get htmlUrl;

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

  /// Product keywords
  @BuiltValueField(wireName: r'keywords')
  BuiltList<String>? get keywords;

  @BuiltValueField(wireName: r'main_image')
  JsonObject? get mainImage;

  @BuiltValueField(wireName: r'media')
  BuiltList<JsonObject?> get media;

  @BuiltValueField(wireName: r'meta')
  JsonObject? get meta;

  @BuiltValueField(wireName: r'metafields')
  BuiltList<MetaField>? get metafields;

  /// Product name
  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'options')
  BuiltList<Attribute>? get options;

  @BuiltValueField(wireName: r'parent_id')
  String? get parentId;

  @BuiltValueField(wireName: r'preorder_campaign')
  PreorderCampaign? get preorderCampaign;

  @BuiltValueField(wireName: r'preorder_slot')
  PreorderSlot? get preorderSlot;

  @BuiltValueField(wireName: r'preorder_slots_available')
  bool get preorderSlotsAvailable;

  @BuiltValueField(wireName: r'preorder_slots_exhausted')
  bool get preorderSlotsExhausted;

  @BuiltValueField(wireName: r'preorder_stock_behavior')
  PreorderStockBehavior? get preorderStockBehavior;
  // enum preorderStockBehaviorEnum {  IN_STOCK_ONLY,  OUT_OF_STOCK_ONLY,  };

  /// Original product price
  @BuiltValueField(wireName: r'price')
  num get price;

  @BuiltValueField(wireName: r'product_class')
  JsonObject? get productClass;

  /// Purchase restrictions
  @BuiltValueField(wireName: r'purchase_restrictions')
  PurchaseRestrictions get purchaseRestrictions;

  @BuiltValueField(wireName: r'quantity')
  int? get quantity;

  /// Product rating information
  @BuiltValueField(wireName: r'rating')
  ProductRating get rating;

  @BuiltValueField(wireName: r'related_products')
  BuiltList<ProductsModelsProduct>? get relatedProducts;

  /// Related products settings
  @BuiltValueField(wireName: r'related_products_settings')
  String get relatedProductsSettings;

  @BuiltValueField(wireName: r'related_products_title')
  String? get relatedProductsTitle;

  /// Whether the product requires shipping
  @BuiltValueField(wireName: r'requires_shipping')
  bool get requiresShipping;

  @BuiltValueField(wireName: r'sale_price')
  num? get salePrice;

  @BuiltValueField(wireName: r'selected_variant')
  ProductsModelsProduct? get selectedVariant;

  @BuiltValueField(wireName: r'seo')
  SEO? get seo;

  @BuiltValueField(wireName: r'shipping_badges')
  BuiltList<BuiltMap<String, JsonObject?>>? get shippingBadges;

  @BuiltValueField(wireName: r'short_description')
  String? get shortDescription;

  /// Stock keeping unit
  @BuiltValueField(wireName: r'sku')
  String get sku;

  /// URL slug
  @BuiltValueField(wireName: r'slug')
  String get slug;

  @BuiltValueField(wireName: r'sold_products_count')
  int? get soldProductsCount;

  /// Stock information across locations
  @BuiltValueField(wireName: r'stocks')
  BuiltList<StockInfo>? get stocks;

  @BuiltValueField(wireName: r'structure')
  ProductStructure get structure;
  // enum structureEnum {  standalone,  parent,  child,  };

  /// Last update timestamp
  @BuiltValueField(wireName: r'updated_at')
  DateTime get updatedAt;

  @BuiltValueField(wireName: r'variants')
  BuiltList<ProductsModelsProduct>? get variants;

  /// List of product videos
  @BuiltValueField(wireName: r'videos')
  BuiltList<ProductVideo>? get videos;

  @BuiltValueField(wireName: r'weight')
  ProductWeight? get weight;

  ProductsModelsProduct._();

  factory ProductsModelsProduct([void updates(ProductsModelsProductBuilder b)]) = _$ProductsModelsProduct;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ProductsModelsProductBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ProductsModelsProduct> get serializer => _$ProductsModelsProductSerializer();
}

class _$ProductsModelsProductSerializer implements PrimitiveSerializer<ProductsModelsProduct> {
  @override
  final Iterable<Type> types = const [ProductsModelsProduct, _$ProductsModelsProduct];

  @override
  final String wireName = r'ProductsModelsProduct';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ProductsModelsProduct object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.additionsPrice != null) {
      yield r'additions_price';
      yield serializers.serialize(
        object.additionsPrice,
        specifiedType: const FullType.nullable(num),
      );
    }
    if (object.attributes != null) {
      yield r'attributes';
      yield serializers.serialize(
        object.attributes,
        specifiedType: const FullType.nullable(BuiltList, [FullType(VariantAttribute)]),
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
    yield r'can_be_preordered';
    yield serializers.serialize(
      object.canBePreordered,
      specifiedType: const FullType(bool),
    );
    if (object.categories != null) {
      yield r'categories';
      yield serializers.serialize(
        object.categories,
        specifiedType: const FullType(BuiltList, [FullType(ProductsModelsCategory)]),
      );
    }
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
    yield r'custom_input_fields';
    yield serializers.serialize(
      object.customInputFields,
      specifiedType: const FullType(BuiltList, [FullType.nullable(JsonObject)]),
    );
    if (object.customOptionFields != null) {
      yield r'custom_option_fields';
      yield serializers.serialize(
        object.customOptionFields,
        specifiedType: const FullType(BuiltList, [FullType(CustomOptionField)]),
      );
    }
    if (object.customUserInputFields != null) {
      yield r'custom_user_input_fields';
      yield serializers.serialize(
        object.customUserInputFields,
        specifiedType: const FullType(BuiltList, [FullType(CustomUserInputField)]),
      );
    }
    if (object.defaultVariantId != null) {
      yield r'default_variant_id';
      yield serializers.serialize(
        object.defaultVariantId,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.description != null) {
      yield r'description';
      yield serializers.serialize(
        object.description,
        specifiedType: const FullType.nullable(String),
      );
    }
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
    if (object.effectivePreorderCampaign != null) {
      yield r'effective_preorder_campaign';
      yield serializers.serialize(
        object.effectivePreorderCampaign,
        specifiedType: const FullType(PreorderCampaign),
      );
    }
    yield r'effective_price';
    yield serializers.serialize(
      object.effectivePrice,
      specifiedType: const FullType(num),
    );
    if (object.formattedAdditionsPrice != null) {
      yield r'formatted_additions_price';
      yield serializers.serialize(
        object.formattedAdditionsPrice,
        specifiedType: const FullType.nullable(String),
      );
    }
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
    if (object.groupProducts != null) {
      yield r'group_products';
      yield serializers.serialize(
        object.groupProducts,
        specifiedType: const FullType.nullable(BuiltList, [FullType(GroupProduct)]),
      );
    }
    yield r'has_fields';
    yield serializers.serialize(
      object.hasFields,
      specifiedType: const FullType(bool),
    );
    yield r'has_options';
    yield serializers.serialize(
      object.hasOptions,
      specifiedType: const FullType(bool),
    );
    yield r'html_url';
    yield serializers.serialize(
      object.htmlUrl,
      specifiedType: const FullType(String),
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
    if (object.keywords != null) {
      yield r'keywords';
      yield serializers.serialize(
        object.keywords,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    yield r'main_image';
    yield object.mainImage == null ? null : serializers.serialize(
      object.mainImage,
      specifiedType: const FullType.nullable(JsonObject),
    );
    yield r'media';
    yield serializers.serialize(
      object.media,
      specifiedType: const FullType(BuiltList, [FullType.nullable(JsonObject)]),
    );
    if (object.meta != null) {
      yield r'meta';
      yield serializers.serialize(
        object.meta,
        specifiedType: const FullType.nullable(JsonObject),
      );
    }
    if (object.metafields != null) {
      yield r'metafields';
      yield serializers.serialize(
        object.metafields,
        specifiedType: const FullType.nullable(BuiltList, [FullType(MetaField)]),
      );
    }
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    if (object.options != null) {
      yield r'options';
      yield serializers.serialize(
        object.options,
        specifiedType: const FullType.nullable(BuiltList, [FullType(Attribute)]),
      );
    }
    if (object.parentId != null) {
      yield r'parent_id';
      yield serializers.serialize(
        object.parentId,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.preorderCampaign != null) {
      yield r'preorder_campaign';
      yield serializers.serialize(
        object.preorderCampaign,
        specifiedType: const FullType(PreorderCampaign),
      );
    }
    if (object.preorderSlot != null) {
      yield r'preorder_slot';
      yield serializers.serialize(
        object.preorderSlot,
        specifiedType: const FullType(PreorderSlot),
      );
    }
    yield r'preorder_slots_available';
    yield serializers.serialize(
      object.preorderSlotsAvailable,
      specifiedType: const FullType(bool),
    );
    yield r'preorder_slots_exhausted';
    yield serializers.serialize(
      object.preorderSlotsExhausted,
      specifiedType: const FullType(bool),
    );
    if (object.preorderStockBehavior != null) {
      yield r'preorder_stock_behavior';
      yield serializers.serialize(
        object.preorderStockBehavior,
        specifiedType: const FullType(PreorderStockBehavior),
      );
    }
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
    yield r'purchase_restrictions';
    yield serializers.serialize(
      object.purchaseRestrictions,
      specifiedType: const FullType(PurchaseRestrictions),
    );
    if (object.quantity != null) {
      yield r'quantity';
      yield serializers.serialize(
        object.quantity,
        specifiedType: const FullType.nullable(int),
      );
    }
    yield r'rating';
    yield serializers.serialize(
      object.rating,
      specifiedType: const FullType(ProductRating),
    );
    if (object.relatedProducts != null) {
      yield r'related_products';
      yield serializers.serialize(
        object.relatedProducts,
        specifiedType: const FullType.nullable(BuiltList, [FullType(ProductsModelsProduct)]),
      );
    }
    yield r'related_products_settings';
    yield serializers.serialize(
      object.relatedProductsSettings,
      specifiedType: const FullType(String),
    );
    if (object.relatedProductsTitle != null) {
      yield r'related_products_title';
      yield serializers.serialize(
        object.relatedProductsTitle,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'requires_shipping';
    yield serializers.serialize(
      object.requiresShipping,
      specifiedType: const FullType(bool),
    );
    if (object.salePrice != null) {
      yield r'sale_price';
      yield serializers.serialize(
        object.salePrice,
        specifiedType: const FullType.nullable(num),
      );
    }
    if (object.selectedVariant != null) {
      yield r'selected_variant';
      yield serializers.serialize(
        object.selectedVariant,
        specifiedType: const FullType(ProductsModelsProduct),
      );
    }
    if (object.seo != null) {
      yield r'seo';
      yield serializers.serialize(
        object.seo,
        specifiedType: const FullType(SEO),
      );
    }
    if (object.shippingBadges != null) {
      yield r'shipping_badges';
      yield serializers.serialize(
        object.shippingBadges,
        specifiedType: const FullType(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
      );
    }
    if (object.shortDescription != null) {
      yield r'short_description';
      yield serializers.serialize(
        object.shortDescription,
        specifiedType: const FullType.nullable(String),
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
    if (object.soldProductsCount != null) {
      yield r'sold_products_count';
      yield serializers.serialize(
        object.soldProductsCount,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.stocks != null) {
      yield r'stocks';
      yield serializers.serialize(
        object.stocks,
        specifiedType: const FullType(BuiltList, [FullType(StockInfo)]),
      );
    }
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
    if (object.variants != null) {
      yield r'variants';
      yield serializers.serialize(
        object.variants,
        specifiedType: const FullType.nullable(BuiltList, [FullType(ProductsModelsProduct)]),
      );
    }
    if (object.videos != null) {
      yield r'videos';
      yield serializers.serialize(
        object.videos,
        specifiedType: const FullType(BuiltList, [FullType(ProductVideo)]),
      );
    }
    if (object.weight != null) {
      yield r'weight';
      yield serializers.serialize(
        object.weight,
        specifiedType: const FullType(ProductWeight),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ProductsModelsProduct object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ProductsModelsProductBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'additions_price':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.additionsPrice = valueDes;
          break;
        case r'attributes':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(VariantAttribute)]),
          ) as BuiltList<VariantAttribute>?;
          if (valueDes == null) continue;
          result.attributes.replace(valueDes);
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
        case r'can_be_preordered':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.canBePreordered = valueDes;
          break;
        case r'categories':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(ProductsModelsCategory)]),
          ) as BuiltList<ProductsModelsCategory>;
          result.categories.replace(valueDes);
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
        case r'custom_input_fields':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType.nullable(JsonObject)]),
          ) as BuiltList<JsonObject?>;
          result.customInputFields.replace(valueDes);
          break;
        case r'custom_option_fields':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(CustomOptionField)]),
          ) as BuiltList<CustomOptionField>;
          result.customOptionFields.replace(valueDes);
          break;
        case r'custom_user_input_fields':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(CustomUserInputField)]),
          ) as BuiltList<CustomUserInputField>;
          result.customUserInputFields.replace(valueDes);
          break;
        case r'default_variant_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.defaultVariantId = valueDes;
          break;
        case r'description':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.description = valueDes;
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
        case r'effective_preorder_campaign':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(PreorderCampaign),
          ) as PreorderCampaign;
          result.effectivePreorderCampaign.replace(valueDes);
          break;
        case r'effective_price':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.effectivePrice = valueDes;
          break;
        case r'formatted_additions_price':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.formattedAdditionsPrice = valueDes;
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
        case r'group_products':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(GroupProduct)]),
          ) as BuiltList<GroupProduct>?;
          if (valueDes == null) continue;
          result.groupProducts.replace(valueDes);
          break;
        case r'has_fields':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.hasFields = valueDes;
          break;
        case r'has_options':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.hasOptions = valueDes;
          break;
        case r'html_url':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.htmlUrl = valueDes;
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
        case r'keywords':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.keywords.replace(valueDes);
          break;
        case r'main_image':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
          result.mainImage = valueDes;
          break;
        case r'media':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType.nullable(JsonObject)]),
          ) as BuiltList<JsonObject?>;
          result.media.replace(valueDes);
          break;
        case r'meta':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
          result.meta = valueDes;
          break;
        case r'metafields':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(MetaField)]),
          ) as BuiltList<MetaField>?;
          if (valueDes == null) continue;
          result.metafields.replace(valueDes);
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'options':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(Attribute)]),
          ) as BuiltList<Attribute>?;
          if (valueDes == null) continue;
          result.options.replace(valueDes);
          break;
        case r'parent_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.parentId = valueDes;
          break;
        case r'preorder_campaign':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(PreorderCampaign),
          ) as PreorderCampaign;
          result.preorderCampaign.replace(valueDes);
          break;
        case r'preorder_slot':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(PreorderSlot),
          ) as PreorderSlot;
          result.preorderSlot.replace(valueDes);
          break;
        case r'preorder_slots_available':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.preorderSlotsAvailable = valueDes;
          break;
        case r'preorder_slots_exhausted':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.preorderSlotsExhausted = valueDes;
          break;
        case r'preorder_stock_behavior':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(PreorderStockBehavior),
          ) as PreorderStockBehavior;
          result.preorderStockBehavior = valueDes;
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
        case r'purchase_restrictions':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(PurchaseRestrictions),
          ) as PurchaseRestrictions;
          result.purchaseRestrictions.replace(valueDes);
          break;
        case r'quantity':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.quantity = valueDes;
          break;
        case r'rating':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ProductRating),
          ) as ProductRating;
          result.rating.replace(valueDes);
          break;
        case r'related_products':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(ProductsModelsProduct)]),
          ) as BuiltList<ProductsModelsProduct>?;
          if (valueDes == null) continue;
          result.relatedProducts.replace(valueDes);
          break;
        case r'related_products_settings':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.relatedProductsSettings = valueDes;
          break;
        case r'related_products_title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.relatedProductsTitle = valueDes;
          break;
        case r'requires_shipping':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.requiresShipping = valueDes;
          break;
        case r'sale_price':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.salePrice = valueDes;
          break;
        case r'selected_variant':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ProductsModelsProduct),
          ) as ProductsModelsProduct;
          result.selectedVariant.replace(valueDes);
          break;
        case r'seo':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SEO),
          ) as SEO;
          result.seo.replace(valueDes);
          break;
        case r'shipping_badges':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
          ) as BuiltList<BuiltMap<String, JsonObject?>>;
          result.shippingBadges.replace(valueDes);
          break;
        case r'short_description':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.shortDescription = valueDes;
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
        case r'sold_products_count':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.soldProductsCount = valueDes;
          break;
        case r'stocks':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(StockInfo)]),
          ) as BuiltList<StockInfo>;
          result.stocks.replace(valueDes);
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
        case r'variants':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(ProductsModelsProduct)]),
          ) as BuiltList<ProductsModelsProduct>?;
          if (valueDes == null) continue;
          result.variants.replace(valueDes);
          break;
        case r'videos':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(ProductVideo)]),
          ) as BuiltList<ProductVideo>;
          result.videos.replace(valueDes);
          break;
        case r'weight':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ProductWeight),
          ) as ProductWeight;
          result.weight.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ProductsModelsProduct deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ProductsModelsProductBuilder();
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

