//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:zid_mobile_sdks/src/generated/model/blog_category.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'paginated_blog_categories.g.dart';

/// PaginatedBlogCategories
///
/// Properties:
/// * [count] 
/// * [page] - Page number
/// * [pageSize] - Items per page
/// * [pagesCount] 
/// * [results] 
@BuiltValue()
abstract class PaginatedBlogCategories implements Built<PaginatedBlogCategories, PaginatedBlogCategoriesBuilder> {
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
  BuiltList<BlogCategory>? get results;

  PaginatedBlogCategories._();

  factory PaginatedBlogCategories([void updates(PaginatedBlogCategoriesBuilder b)]) = _$PaginatedBlogCategories;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PaginatedBlogCategoriesBuilder b) => b
      ..page = 1
      ..pageSize = 24
      ..results = ListBuilder();

  @BuiltValueSerializer(custom: true)
  static Serializer<PaginatedBlogCategories> get serializer => _$PaginatedBlogCategoriesSerializer();
}

class _$PaginatedBlogCategoriesSerializer implements PrimitiveSerializer<PaginatedBlogCategories> {
  @override
  final Iterable<Type> types = const [PaginatedBlogCategories, _$PaginatedBlogCategories];

  @override
  final String wireName = r'PaginatedBlogCategories';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PaginatedBlogCategories object, {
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
    if (object.results != null) {
      yield r'results';
      yield serializers.serialize(
        object.results,
        specifiedType: const FullType(BuiltList, [FullType(BlogCategory)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    PaginatedBlogCategories object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PaginatedBlogCategoriesBuilder result,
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
            specifiedType: const FullType(BuiltList, [FullType(BlogCategory)]),
          ) as BuiltList<BlogCategory>;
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
  PaginatedBlogCategories deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PaginatedBlogCategoriesBuilder();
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

