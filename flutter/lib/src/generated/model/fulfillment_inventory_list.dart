//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:zid_mobile_sdks/src/generated/model/fulfillment_inventory.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'fulfillment_inventory_list.g.dart';

/// FulfillmentInventoryList
///
/// Properties:
/// * [count] 
/// * [page] - Page number
/// * [pageSize] - Items per page
/// * [pagesCount] 
/// * [results] 
@BuiltValue()
abstract class FulfillmentInventoryList implements Built<FulfillmentInventoryList, FulfillmentInventoryListBuilder> {
  @BuiltValueField(wireName: r'count')
  int get count;

  /// Page number
  @BuiltValueField(wireName: r'page')
  int? get page;

  /// Items per page
  @BuiltValueField(wireName: r'page_size')
  int? get pageSize;

  @BuiltValueField(wireName: r'pages_count')
  int get pagesCount;

  @BuiltValueField(wireName: r'results')
  BuiltList<FulfillmentInventory> get results;

  FulfillmentInventoryList._();

  factory FulfillmentInventoryList([void updates(FulfillmentInventoryListBuilder b)]) = _$FulfillmentInventoryList;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(FulfillmentInventoryListBuilder b) => b
      ..page = 1
      ..pageSize = 24;

  @BuiltValueSerializer(custom: true)
  static Serializer<FulfillmentInventoryList> get serializer => _$FulfillmentInventoryListSerializer();
}

class _$FulfillmentInventoryListSerializer implements PrimitiveSerializer<FulfillmentInventoryList> {
  @override
  final Iterable<Type> types = const [FulfillmentInventoryList, _$FulfillmentInventoryList];

  @override
  final String wireName = r'FulfillmentInventoryList';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    FulfillmentInventoryList object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'count';
    yield serializers.serialize(
      object.count,
      specifiedType: const FullType(int),
    );
    if (object.page != null) {
      yield r'page';
      yield serializers.serialize(
        object.page,
        specifiedType: const FullType(int),
      );
    }
    if (object.pageSize != null) {
      yield r'page_size';
      yield serializers.serialize(
        object.pageSize,
        specifiedType: const FullType(int),
      );
    }
    yield r'pages_count';
    yield serializers.serialize(
      object.pagesCount,
      specifiedType: const FullType(int),
    );
    yield r'results';
    yield serializers.serialize(
      object.results,
      specifiedType: const FullType(BuiltList, [FullType(FulfillmentInventory)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    FulfillmentInventoryList object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required FulfillmentInventoryListBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'count':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.count = valueDes;
          break;
        case r'page':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.page = valueDes;
          break;
        case r'page_size':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.pageSize = valueDes;
          break;
        case r'pages_count':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.pagesCount = valueDes;
          break;
        case r'results':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(FulfillmentInventory)]),
          ) as BuiltList<FulfillmentInventory>;
          result.results.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  FulfillmentInventoryList deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = FulfillmentInventoryListBuilder();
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

