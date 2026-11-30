//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:zid_mobile_sdks/src/generated/model/product_custom_field.dart';
import 'package:zid_mobile_sdks/src/generated/model/bundle_sub_item.dart';
import 'package:zid_mobile_sdks/src/generated/model/image.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'cart_product.g.dart';

/// CartProduct
///
/// Properties:
/// * [additionsPrice] 
/// * [additionsPriceString] 
/// * [customFields] 
/// * [errorMessage] 
/// * [errorMessages] 
/// * [grossPrice] 
/// * [grossPriceString] 
/// * [grossSalePrice] 
/// * [grossSalePriceString] 
/// * [id] 
/// * [images] 
/// * [isDiscounted] 
/// * [isOriginalProductAvailable] 
/// * [isOriginalQuantityFinished] 
/// * [isProductPriceUpdated] 
/// * [isPublished] 
/// * [isRequestedQuantityEnough] 
/// * [isTaxable] 
/// * [meta] 
/// * [name] 
/// * [netAdditionsPrice] 
/// * [netAdditionsPriceString] 
/// * [netPrice] 
/// * [netPriceString] 
/// * [netSalePrice] 
/// * [netSalePriceString] 
/// * [originalProductQuantity] 
/// * [parentId] 
/// * [parentName] 
/// * [price] 
/// * [priceBefore] 
/// * [priceBeforeString] 
/// * [priceString] 
/// * [productClass] 
/// * [productId] 
/// * [purchaseRestrictions] 
/// * [quantity] 
/// * [sku] 
/// * [subItems] 
/// * [taxAmount] 
/// * [taxAmountString] 
/// * [taxPercentage] 
/// * [total] 
/// * [totalBefore] 
/// * [totalBeforeString] 
/// * [totalString] 
/// * [url] 
@BuiltValue()
abstract class CartProduct implements Built<CartProduct, CartProductBuilder> {
  @BuiltValueField(wireName: r'additions_price')
  num? get additionsPrice;

  @BuiltValueField(wireName: r'additions_price_string')
  String? get additionsPriceString;

  @BuiltValueField(wireName: r'custom_fields')
  BuiltList<ProductCustomField>? get customFields;

  @BuiltValueField(wireName: r'error_message')
  String get errorMessage;

  @BuiltValueField(wireName: r'error_messages')
  BuiltMap<String, String>? get errorMessages;

  @BuiltValueField(wireName: r'gross_price')
  num get grossPrice;

  @BuiltValueField(wireName: r'gross_price_string')
  String get grossPriceString;

  @BuiltValueField(wireName: r'gross_sale_price')
  num? get grossSalePrice;

  @BuiltValueField(wireName: r'gross_sale_price_string')
  String? get grossSalePriceString;

  @BuiltValueField(wireName: r'id')
  JsonObject? get id;

  @BuiltValueField(wireName: r'images')
  BuiltList<Image>? get images;

  @BuiltValueField(wireName: r'is_discounted')
  bool get isDiscounted;

  @BuiltValueField(wireName: r'is_original_product_available')
  bool get isOriginalProductAvailable;

  @BuiltValueField(wireName: r'is_original_quantity_finished')
  bool? get isOriginalQuantityFinished;

  @BuiltValueField(wireName: r'is_product_price_updated')
  bool get isProductPriceUpdated;

  @BuiltValueField(wireName: r'is_published')
  bool get isPublished;

  @BuiltValueField(wireName: r'is_requested_quantity_enough')
  bool? get isRequestedQuantityEnough;

  @BuiltValueField(wireName: r'is_taxable')
  bool get isTaxable;

  @BuiltValueField(wireName: r'meta')
  BuiltMap<String, JsonObject?>? get meta;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'net_additions_price')
  num? get netAdditionsPrice;

  @BuiltValueField(wireName: r'net_additions_price_string')
  String? get netAdditionsPriceString;

  @BuiltValueField(wireName: r'net_price')
  num get netPrice;

  @BuiltValueField(wireName: r'net_price_string')
  String get netPriceString;

  @BuiltValueField(wireName: r'net_sale_price')
  num? get netSalePrice;

  @BuiltValueField(wireName: r'net_sale_price_string')
  String? get netSalePriceString;

  @BuiltValueField(wireName: r'original_product_quantity')
  int? get originalProductQuantity;

  @BuiltValueField(wireName: r'parent_id')
  String? get parentId;

  @BuiltValueField(wireName: r'parent_name')
  String? get parentName;

  @BuiltValueField(wireName: r'price')
  num get price;

  @BuiltValueField(wireName: r'price_before')
  num? get priceBefore;

  @BuiltValueField(wireName: r'price_before_string')
  String? get priceBeforeString;

  @BuiltValueField(wireName: r'price_string')
  String get priceString;

  @BuiltValueField(wireName: r'product_class')
  String? get productClass;

  @BuiltValueField(wireName: r'product_id')
  String get productId;

  @BuiltValueField(wireName: r'purchase_restrictions')
  BuiltMap<String, JsonObject?>? get purchaseRestrictions;

  @BuiltValueField(wireName: r'quantity')
  int get quantity;

  @BuiltValueField(wireName: r'sku')
  String get sku;

  @BuiltValueField(wireName: r'sub_items')
  BuiltList<BundleSubItem>? get subItems;

  @BuiltValueField(wireName: r'tax_amount')
  num get taxAmount;

  @BuiltValueField(wireName: r'tax_amount_string')
  String get taxAmountString;

  @BuiltValueField(wireName: r'tax_percentage')
  num get taxPercentage;

  @BuiltValueField(wireName: r'total')
  num get total;

  @BuiltValueField(wireName: r'total_before')
  num? get totalBefore;

  @BuiltValueField(wireName: r'total_before_string')
  String? get totalBeforeString;

  @BuiltValueField(wireName: r'total_string')
  String get totalString;

  @BuiltValueField(wireName: r'url')
  String get url;

  CartProduct._();

  factory CartProduct([void updates(CartProductBuilder b)]) = _$CartProduct;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CartProductBuilder b) => b
      ..isOriginalQuantityFinished = false
      ..isRequestedQuantityEnough = true;

  @BuiltValueSerializer(custom: true)
  static Serializer<CartProduct> get serializer => _$CartProductSerializer();
}

class _$CartProductSerializer implements PrimitiveSerializer<CartProduct> {
  @override
  final Iterable<Type> types = const [CartProduct, _$CartProduct];

  @override
  final String wireName = r'CartProduct';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CartProduct object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.additionsPrice != null) {
      yield r'additions_price';
      yield serializers.serialize(
        object.additionsPrice,
        specifiedType: const FullType.nullable(num),
      );
    }
    if (object.additionsPriceString != null) {
      yield r'additions_price_string';
      yield serializers.serialize(
        object.additionsPriceString,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.customFields != null) {
      yield r'custom_fields';
      yield serializers.serialize(
        object.customFields,
        specifiedType: const FullType.nullable(BuiltList, [FullType(ProductCustomField)]),
      );
    }
    yield r'error_message';
    yield serializers.serialize(
      object.errorMessage,
      specifiedType: const FullType(String),
    );
    if (object.errorMessages != null) {
      yield r'error_messages';
      yield serializers.serialize(
        object.errorMessages,
        specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType(String)]),
      );
    }
    yield r'gross_price';
    yield serializers.serialize(
      object.grossPrice,
      specifiedType: const FullType(num),
    );
    yield r'gross_price_string';
    yield serializers.serialize(
      object.grossPriceString,
      specifiedType: const FullType(String),
    );
    if (object.grossSalePrice != null) {
      yield r'gross_sale_price';
      yield serializers.serialize(
        object.grossSalePrice,
        specifiedType: const FullType.nullable(num),
      );
    }
    if (object.grossSalePriceString != null) {
      yield r'gross_sale_price_string';
      yield serializers.serialize(
        object.grossSalePriceString,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'id';
    yield object.id == null ? null : serializers.serialize(
      object.id,
      specifiedType: const FullType.nullable(JsonObject),
    );
    if (object.images != null) {
      yield r'images';
      yield serializers.serialize(
        object.images,
        specifiedType: const FullType(BuiltList, [FullType(Image)]),
      );
    }
    yield r'is_discounted';
    yield serializers.serialize(
      object.isDiscounted,
      specifiedType: const FullType(bool),
    );
    yield r'is_original_product_available';
    yield serializers.serialize(
      object.isOriginalProductAvailable,
      specifiedType: const FullType(bool),
    );
    if (object.isOriginalQuantityFinished != null) {
      yield r'is_original_quantity_finished';
      yield serializers.serialize(
        object.isOriginalQuantityFinished,
        specifiedType: const FullType(bool),
      );
    }
    yield r'is_product_price_updated';
    yield serializers.serialize(
      object.isProductPriceUpdated,
      specifiedType: const FullType(bool),
    );
    yield r'is_published';
    yield serializers.serialize(
      object.isPublished,
      specifiedType: const FullType(bool),
    );
    if (object.isRequestedQuantityEnough != null) {
      yield r'is_requested_quantity_enough';
      yield serializers.serialize(
        object.isRequestedQuantityEnough,
        specifiedType: const FullType(bool),
      );
    }
    yield r'is_taxable';
    yield serializers.serialize(
      object.isTaxable,
      specifiedType: const FullType(bool),
    );
    if (object.meta != null) {
      yield r'meta';
      yield serializers.serialize(
        object.meta,
        specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
      );
    }
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    if (object.netAdditionsPrice != null) {
      yield r'net_additions_price';
      yield serializers.serialize(
        object.netAdditionsPrice,
        specifiedType: const FullType.nullable(num),
      );
    }
    if (object.netAdditionsPriceString != null) {
      yield r'net_additions_price_string';
      yield serializers.serialize(
        object.netAdditionsPriceString,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'net_price';
    yield serializers.serialize(
      object.netPrice,
      specifiedType: const FullType(num),
    );
    yield r'net_price_string';
    yield serializers.serialize(
      object.netPriceString,
      specifiedType: const FullType(String),
    );
    if (object.netSalePrice != null) {
      yield r'net_sale_price';
      yield serializers.serialize(
        object.netSalePrice,
        specifiedType: const FullType.nullable(num),
      );
    }
    if (object.netSalePriceString != null) {
      yield r'net_sale_price_string';
      yield serializers.serialize(
        object.netSalePriceString,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.originalProductQuantity != null) {
      yield r'original_product_quantity';
      yield serializers.serialize(
        object.originalProductQuantity,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.parentId != null) {
      yield r'parent_id';
      yield serializers.serialize(
        object.parentId,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.parentName != null) {
      yield r'parent_name';
      yield serializers.serialize(
        object.parentName,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'price';
    yield serializers.serialize(
      object.price,
      specifiedType: const FullType(num),
    );
    if (object.priceBefore != null) {
      yield r'price_before';
      yield serializers.serialize(
        object.priceBefore,
        specifiedType: const FullType.nullable(num),
      );
    }
    if (object.priceBeforeString != null) {
      yield r'price_before_string';
      yield serializers.serialize(
        object.priceBeforeString,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'price_string';
    yield serializers.serialize(
      object.priceString,
      specifiedType: const FullType(String),
    );
    if (object.productClass != null) {
      yield r'product_class';
      yield serializers.serialize(
        object.productClass,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'product_id';
    yield serializers.serialize(
      object.productId,
      specifiedType: const FullType(String),
    );
    if (object.purchaseRestrictions != null) {
      yield r'purchase_restrictions';
      yield serializers.serialize(
        object.purchaseRestrictions,
        specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
      );
    }
    yield r'quantity';
    yield serializers.serialize(
      object.quantity,
      specifiedType: const FullType(int),
    );
    yield r'sku';
    yield serializers.serialize(
      object.sku,
      specifiedType: const FullType(String),
    );
    if (object.subItems != null) {
      yield r'sub_items';
      yield serializers.serialize(
        object.subItems,
        specifiedType: const FullType.nullable(BuiltList, [FullType(BundleSubItem)]),
      );
    }
    yield r'tax_amount';
    yield serializers.serialize(
      object.taxAmount,
      specifiedType: const FullType(num),
    );
    yield r'tax_amount_string';
    yield serializers.serialize(
      object.taxAmountString,
      specifiedType: const FullType(String),
    );
    yield r'tax_percentage';
    yield serializers.serialize(
      object.taxPercentage,
      specifiedType: const FullType(num),
    );
    yield r'total';
    yield serializers.serialize(
      object.total,
      specifiedType: const FullType(num),
    );
    if (object.totalBefore != null) {
      yield r'total_before';
      yield serializers.serialize(
        object.totalBefore,
        specifiedType: const FullType.nullable(num),
      );
    }
    if (object.totalBeforeString != null) {
      yield r'total_before_string';
      yield serializers.serialize(
        object.totalBeforeString,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'total_string';
    yield serializers.serialize(
      object.totalString,
      specifiedType: const FullType(String),
    );
    yield r'url';
    yield serializers.serialize(
      object.url,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    CartProduct object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CartProductBuilder result,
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
        case r'additions_price_string':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.additionsPriceString = valueDes;
          break;
        case r'custom_fields':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(ProductCustomField)]),
          ) as BuiltList<ProductCustomField>?;
          if (valueDes == null) continue;
          result.customFields.replace(valueDes);
          break;
        case r'error_message':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.errorMessage = valueDes;
          break;
        case r'error_messages':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType(String)]),
          ) as BuiltMap<String, String>?;
          if (valueDes == null) continue;
          result.errorMessages.replace(valueDes);
          break;
        case r'gross_price':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.grossPrice = valueDes;
          break;
        case r'gross_price_string':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.grossPriceString = valueDes;
          break;
        case r'gross_sale_price':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.grossSalePrice = valueDes;
          break;
        case r'gross_sale_price_string':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.grossSalePriceString = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
          result.id = valueDes;
          break;
        case r'images':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(Image)]),
          ) as BuiltList<Image>;
          result.images.replace(valueDes);
          break;
        case r'is_discounted':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isDiscounted = valueDes;
          break;
        case r'is_original_product_available':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isOriginalProductAvailable = valueDes;
          break;
        case r'is_original_quantity_finished':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isOriginalQuantityFinished = valueDes;
          break;
        case r'is_product_price_updated':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isProductPriceUpdated = valueDes;
          break;
        case r'is_published':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isPublished = valueDes;
          break;
        case r'is_requested_quantity_enough':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isRequestedQuantityEnough = valueDes;
          break;
        case r'is_taxable':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isTaxable = valueDes;
          break;
        case r'meta':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>?;
          if (valueDes == null) continue;
          result.meta.replace(valueDes);
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'net_additions_price':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.netAdditionsPrice = valueDes;
          break;
        case r'net_additions_price_string':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.netAdditionsPriceString = valueDes;
          break;
        case r'net_price':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.netPrice = valueDes;
          break;
        case r'net_price_string':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.netPriceString = valueDes;
          break;
        case r'net_sale_price':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.netSalePrice = valueDes;
          break;
        case r'net_sale_price_string':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.netSalePriceString = valueDes;
          break;
        case r'original_product_quantity':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.originalProductQuantity = valueDes;
          break;
        case r'parent_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.parentId = valueDes;
          break;
        case r'parent_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.parentName = valueDes;
          break;
        case r'price':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.price = valueDes;
          break;
        case r'price_before':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.priceBefore = valueDes;
          break;
        case r'price_before_string':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.priceBeforeString = valueDes;
          break;
        case r'price_string':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.priceString = valueDes;
          break;
        case r'product_class':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.productClass = valueDes;
          break;
        case r'product_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.productId = valueDes;
          break;
        case r'purchase_restrictions':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>?;
          if (valueDes == null) continue;
          result.purchaseRestrictions.replace(valueDes);
          break;
        case r'quantity':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.quantity = valueDes;
          break;
        case r'sku':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.sku = valueDes;
          break;
        case r'sub_items':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(BundleSubItem)]),
          ) as BuiltList<BundleSubItem>?;
          if (valueDes == null) continue;
          result.subItems.replace(valueDes);
          break;
        case r'tax_amount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.taxAmount = valueDes;
          break;
        case r'tax_amount_string':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.taxAmountString = valueDes;
          break;
        case r'tax_percentage':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.taxPercentage = valueDes;
          break;
        case r'total':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.total = valueDes;
          break;
        case r'total_before':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.totalBefore = valueDes;
          break;
        case r'total_before_string':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.totalBeforeString = valueDes;
          break;
        case r'total_string':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.totalString = valueDes;
          break;
        case r'url':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.url = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CartProduct deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CartProductBuilder();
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

