//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/product_selection_group_item.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'product_selection_group.g.dart';

/// ProductSelectionGroup
///
/// Properties:
/// * [allowDuplicateItems] 
/// * [items] 
/// * [name] 
/// * [requiredSelectionCount] 
/// * [selectionGroupId] 
@BuiltValue()
abstract class ProductSelectionGroup implements Built<ProductSelectionGroup, ProductSelectionGroupBuilder> {
  @BuiltValueField(wireName: r'allow_duplicate_items')
  bool get allowDuplicateItems;

  @BuiltValueField(wireName: r'items')
  BuiltList<ProductSelectionGroupItem>? get items;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'required_selection_count')
  int get requiredSelectionCount;

  @BuiltValueField(wireName: r'selection_group_id')
  String get selectionGroupId;

  ProductSelectionGroup._();

  factory ProductSelectionGroup([void updates(ProductSelectionGroupBuilder b)]) = _$ProductSelectionGroup;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ProductSelectionGroupBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ProductSelectionGroup> get serializer => _$ProductSelectionGroupSerializer();
}

class _$ProductSelectionGroupSerializer implements PrimitiveSerializer<ProductSelectionGroup> {
  @override
  final Iterable<Type> types = const [ProductSelectionGroup, _$ProductSelectionGroup];

  @override
  final String wireName = r'ProductSelectionGroup';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ProductSelectionGroup object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'allow_duplicate_items';
    yield serializers.serialize(
      object.allowDuplicateItems,
      specifiedType: const FullType(bool),
    );
    if (object.items != null) {
      yield r'items';
      yield serializers.serialize(
        object.items,
        specifiedType: const FullType(BuiltList, [FullType(ProductSelectionGroupItem)]),
      );
    }
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    yield r'required_selection_count';
    yield serializers.serialize(
      object.requiredSelectionCount,
      specifiedType: const FullType(int),
    );
    yield r'selection_group_id';
    yield serializers.serialize(
      object.selectionGroupId,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ProductSelectionGroup object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ProductSelectionGroupBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'allow_duplicate_items':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.allowDuplicateItems = valueDes;
          break;
        case r'items':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(ProductSelectionGroupItem)]),
          ) as BuiltList<ProductSelectionGroupItem>;
          result.items.replace(valueDes);
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'required_selection_count':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.requiredSelectionCount = valueDes;
          break;
        case r'selection_group_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.selectionGroupId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ProductSelectionGroup deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ProductSelectionGroupBuilder();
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

