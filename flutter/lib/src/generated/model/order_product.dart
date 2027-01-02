//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:zid_mobile_sdks/src/generated/model/product_custom_field.dart';
import 'package:zid_mobile_sdks/src/generated/model/image.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'order_product.g.dart';

/// OrderProduct
///
/// Properties:
/// * [categories] 
/// * [customFields] 
/// * [downloadables] 
/// * [downloadablesZipped] 
/// * [id] 
/// * [images] 
/// * [isDiscounted] 
/// * [isExternalProduct] 
/// * [isTaxable] 
/// * [name] 
/// * [orderProductId] 
/// * [parentId] 
/// * [price] 
/// * [productClass] 
/// * [quantity] 
/// * [shortDescription] 
/// * [sku] 
/// * [total] 
/// * [totalString] 
/// * [vouchers] 
/// * [weight] 
@BuiltValue()
abstract class OrderProduct implements Built<OrderProduct, OrderProductBuilder> {
  @BuiltValueField(wireName: r'categories')
  BuiltList<BuiltMap<String, JsonObject?>>? get categories;

  @BuiltValueField(wireName: r'custom_fields')
  BuiltList<ProductCustomField>? get customFields;

  @BuiltValueField(wireName: r'downloadables')
  BuiltList<BuiltMap<String, JsonObject?>>? get downloadables;

  @BuiltValueField(wireName: r'downloadables_zipped')
  BuiltMap<String, JsonObject?>? get downloadablesZipped;

  @BuiltValueField(wireName: r'id')
  String? get id;

  @BuiltValueField(wireName: r'images')
  BuiltList<Image>? get images;

  @BuiltValueField(wireName: r'is_discounted')
  bool? get isDiscounted;

  @BuiltValueField(wireName: r'is_external_product')
  bool? get isExternalProduct;

  @BuiltValueField(wireName: r'is_taxable')
  bool get isTaxable;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'order_product_id')
  int? get orderProductId;

  @BuiltValueField(wireName: r'parent_id')
  String? get parentId;

  @BuiltValueField(wireName: r'price')
  JsonObject? get price;

  @BuiltValueField(wireName: r'product_class')
  JsonObject? get productClass;

  @BuiltValueField(wireName: r'quantity')
  int get quantity;

  @BuiltValueField(wireName: r'short_description')
  BuiltMap<String, JsonObject?>? get shortDescription;

  @BuiltValueField(wireName: r'sku')
  String get sku;

  @BuiltValueField(wireName: r'total')
  String get total;

  @BuiltValueField(wireName: r'total_string')
  String get totalString;

  @BuiltValueField(wireName: r'vouchers')
  BuiltList<BuiltMap<String, JsonObject?>>? get vouchers;

  @BuiltValueField(wireName: r'weight')
  BuiltMap<String, JsonObject?>? get weight;

  OrderProduct._();

  factory OrderProduct([void updates(OrderProductBuilder b)]) = _$OrderProduct;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(OrderProductBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<OrderProduct> get serializer => _$OrderProductSerializer();
}

class _$OrderProductSerializer implements PrimitiveSerializer<OrderProduct> {
  @override
  final Iterable<Type> types = const [OrderProduct, _$OrderProduct];

  @override
  final String wireName = r'OrderProduct';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    OrderProduct object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.categories != null) {
      yield r'categories';
      yield serializers.serialize(
        object.categories,
        specifiedType: const FullType.nullable(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
      );
    }
    if (object.customFields != null) {
      yield r'custom_fields';
      yield serializers.serialize(
        object.customFields,
        specifiedType: const FullType.nullable(BuiltList, [FullType(ProductCustomField)]),
      );
    }
    if (object.downloadables != null) {
      yield r'downloadables';
      yield serializers.serialize(
        object.downloadables,
        specifiedType: const FullType.nullable(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
      );
    }
    if (object.downloadablesZipped != null) {
      yield r'downloadables_zipped';
      yield serializers.serialize(
        object.downloadablesZipped,
        specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
      );
    }
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.images != null) {
      yield r'images';
      yield serializers.serialize(
        object.images,
        specifiedType: const FullType(BuiltList, [FullType(Image)]),
      );
    }
    if (object.isDiscounted != null) {
      yield r'is_discounted';
      yield serializers.serialize(
        object.isDiscounted,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.isExternalProduct != null) {
      yield r'is_external_product';
      yield serializers.serialize(
        object.isExternalProduct,
        specifiedType: const FullType.nullable(bool),
      );
    }
    yield r'is_taxable';
    yield serializers.serialize(
      object.isTaxable,
      specifiedType: const FullType(bool),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    if (object.orderProductId != null) {
      yield r'order_product_id';
      yield serializers.serialize(
        object.orderProductId,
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
    yield r'price';
    yield object.price == null ? null : serializers.serialize(
      object.price,
      specifiedType: const FullType.nullable(JsonObject),
    );
    if (object.productClass != null) {
      yield r'product_class';
      yield serializers.serialize(
        object.productClass,
        specifiedType: const FullType.nullable(JsonObject),
      );
    }
    yield r'quantity';
    yield serializers.serialize(
      object.quantity,
      specifiedType: const FullType(int),
    );
    if (object.shortDescription != null) {
      yield r'short_description';
      yield serializers.serialize(
        object.shortDescription,
        specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
      );
    }
    yield r'sku';
    yield serializers.serialize(
      object.sku,
      specifiedType: const FullType(String),
    );
    yield r'total';
    yield serializers.serialize(
      object.total,
      specifiedType: const FullType(String),
    );
    yield r'total_string';
    yield serializers.serialize(
      object.totalString,
      specifiedType: const FullType(String),
    );
    if (object.vouchers != null) {
      yield r'vouchers';
      yield serializers.serialize(
        object.vouchers,
        specifiedType: const FullType.nullable(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
      );
    }
    if (object.weight != null) {
      yield r'weight';
      yield serializers.serialize(
        object.weight,
        specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    OrderProduct object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required OrderProductBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'categories':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
          ) as BuiltList<BuiltMap<String, JsonObject?>>?;
          if (valueDes == null) continue;
          result.categories.replace(valueDes);
          break;
        case r'custom_fields':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(ProductCustomField)]),
          ) as BuiltList<ProductCustomField>?;
          if (valueDes == null) continue;
          result.customFields.replace(valueDes);
          break;
        case r'downloadables':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
          ) as BuiltList<BuiltMap<String, JsonObject?>>?;
          if (valueDes == null) continue;
          result.downloadables.replace(valueDes);
          break;
        case r'downloadables_zipped':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>?;
          if (valueDes == null) continue;
          result.downloadablesZipped.replace(valueDes);
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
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
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isDiscounted = valueDes;
          break;
        case r'is_external_product':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isExternalProduct = valueDes;
          break;
        case r'is_taxable':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isTaxable = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'order_product_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.orderProductId = valueDes;
          break;
        case r'parent_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.parentId = valueDes;
          break;
        case r'price':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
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
            specifiedType: const FullType(int),
          ) as int;
          result.quantity = valueDes;
          break;
        case r'short_description':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>?;
          if (valueDes == null) continue;
          result.shortDescription.replace(valueDes);
          break;
        case r'sku':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.sku = valueDes;
          break;
        case r'total':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.total = valueDes;
          break;
        case r'total_string':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.totalString = valueDes;
          break;
        case r'vouchers':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
          ) as BuiltList<BuiltMap<String, JsonObject?>>?;
          if (valueDes == null) continue;
          result.vouchers.replace(valueDes);
          break;
        case r'weight':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>?;
          if (valueDes == null) continue;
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
  OrderProduct deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = OrderProductBuilder();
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

