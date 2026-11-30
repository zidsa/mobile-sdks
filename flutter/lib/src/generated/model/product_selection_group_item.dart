//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'product_selection_group_item.g.dart';

/// ProductSelectionGroupItem
///
/// Properties:
/// * [itemId] 
/// * [variants] 
@BuiltValue()
abstract class ProductSelectionGroupItem implements Built<ProductSelectionGroupItem, ProductSelectionGroupItemBuilder> {
  @BuiltValueField(wireName: r'item_id')
  String get itemId;

  @BuiltValueField(wireName: r'variants')
  BuiltList<ProductSelectionGroupItem>? get variants;

  ProductSelectionGroupItem._();

  factory ProductSelectionGroupItem([void updates(ProductSelectionGroupItemBuilder b)]) = _$ProductSelectionGroupItem;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ProductSelectionGroupItemBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ProductSelectionGroupItem> get serializer => _$ProductSelectionGroupItemSerializer();
}

class _$ProductSelectionGroupItemSerializer implements PrimitiveSerializer<ProductSelectionGroupItem> {
  @override
  final Iterable<Type> types = const [ProductSelectionGroupItem, _$ProductSelectionGroupItem];

  @override
  final String wireName = r'ProductSelectionGroupItem';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ProductSelectionGroupItem object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'item_id';
    yield serializers.serialize(
      object.itemId,
      specifiedType: const FullType(String),
    );
    if (object.variants != null) {
      yield r'variants';
      yield serializers.serialize(
        object.variants,
        specifiedType: const FullType.nullable(BuiltList, [FullType(ProductSelectionGroupItem)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ProductSelectionGroupItem object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ProductSelectionGroupItemBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'item_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.itemId = valueDes;
          break;
        case r'variants':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(ProductSelectionGroupItem)]),
          ) as BuiltList<ProductSelectionGroupItem>?;
          if (valueDes == null) continue;
          result.variants.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ProductSelectionGroupItem deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ProductSelectionGroupItemBuilder();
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

