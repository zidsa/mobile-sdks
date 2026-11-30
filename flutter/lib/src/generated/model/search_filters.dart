//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/price_filter.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'search_filters.g.dart';

/// SearchFilters
///
/// Properties:
/// * [categories] 
/// * [price] 
@BuiltValue()
abstract class SearchFilters implements Built<SearchFilters, SearchFiltersBuilder> {
  @BuiltValueField(wireName: r'categories')
  BuiltList<String>? get categories;

  @BuiltValueField(wireName: r'price')
  PriceFilter? get price;

  SearchFilters._();

  factory SearchFilters([void updates(SearchFiltersBuilder b)]) = _$SearchFilters;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SearchFiltersBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SearchFilters> get serializer => _$SearchFiltersSerializer();
}

class _$SearchFiltersSerializer implements PrimitiveSerializer<SearchFilters> {
  @override
  final Iterable<Type> types = const [SearchFilters, _$SearchFilters];

  @override
  final String wireName = r'SearchFilters';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SearchFilters object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.categories != null) {
      yield r'categories';
      yield serializers.serialize(
        object.categories,
        specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
      );
    }
    if (object.price != null) {
      yield r'price';
      yield serializers.serialize(
        object.price,
        specifiedType: const FullType(PriceFilter),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    SearchFilters object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SearchFiltersBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'categories':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.categories.replace(valueDes);
          break;
        case r'price':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(PriceFilter),
          ) as PriceFilter;
          result.price.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SearchFilters deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SearchFiltersBuilder();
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

