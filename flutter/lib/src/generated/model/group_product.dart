//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/products_models_product.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'group_product.g.dart';

/// GroupProduct
///
/// Properties:
/// * [id] 
/// * [inStock] 
/// * [item] 
/// * [itemId] 
/// * [itemQuantity] 
/// * [originProductId] 
@BuiltValue()
abstract class GroupProduct implements Built<GroupProduct, GroupProductBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'in_stock')
  bool? get inStock;

  @BuiltValueField(wireName: r'item')
  ProductsModelsProduct get item;

  @BuiltValueField(wireName: r'item_id')
  String get itemId;

  @BuiltValueField(wireName: r'item_quantity')
  int get itemQuantity;

  @BuiltValueField(wireName: r'origin_product_id')
  String get originProductId;

  GroupProduct._();

  factory GroupProduct([void updates(GroupProductBuilder b)]) = _$GroupProduct;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(GroupProductBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<GroupProduct> get serializer => _$GroupProductSerializer();
}

class _$GroupProductSerializer implements PrimitiveSerializer<GroupProduct> {
  @override
  final Iterable<Type> types = const [GroupProduct, _$GroupProduct];

  @override
  final String wireName = r'GroupProduct';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    GroupProduct object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    if (object.inStock != null) {
      yield r'in_stock';
      yield serializers.serialize(
        object.inStock,
        specifiedType: const FullType.nullable(bool),
      );
    }
    yield r'item';
    yield serializers.serialize(
      object.item,
      specifiedType: const FullType(ProductsModelsProduct),
    );
    yield r'item_id';
    yield serializers.serialize(
      object.itemId,
      specifiedType: const FullType(String),
    );
    yield r'item_quantity';
    yield serializers.serialize(
      object.itemQuantity,
      specifiedType: const FullType(int),
    );
    yield r'origin_product_id';
    yield serializers.serialize(
      object.originProductId,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    GroupProduct object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required GroupProductBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'in_stock':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.inStock = valueDes;
          break;
        case r'item':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ProductsModelsProduct),
          ) as ProductsModelsProduct;
          result.item.replace(valueDes);
          break;
        case r'item_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.itemId = valueDes;
          break;
        case r'item_quantity':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.itemQuantity = valueDes;
          break;
        case r'origin_product_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.originProductId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  GroupProduct deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GroupProductBuilder();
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

