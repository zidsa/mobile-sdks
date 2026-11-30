//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/blog_post_media.dart';
import 'package:built_collection/built_collection.dart';
import 'package:zid_mobile_sdks/src/generated/model/seo.dart';
import 'package:zid_mobile_sdks/src/generated/model/blog_category_short.dart';
import 'package:zid_mobile_sdks/src/generated/model/blog_tag.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'blog_post.g.dart';

/// BlogPost
///
/// Properties:
/// * [category] 
/// * [content] 
/// * [cover] 
/// * [id] 
/// * [publishedAt] 
/// * [recommendedProductIds] 
/// * [relatedPosts] 
/// * [seo] 
/// * [slug] 
/// * [snippet] 
/// * [tags] 
/// * [title] 
@BuiltValue()
abstract class BlogPost implements Built<BlogPost, BlogPostBuilder> {
  @BuiltValueField(wireName: r'category')
  BlogCategoryShort? get category;

  @BuiltValueField(wireName: r'content')
  String? get content;

  @BuiltValueField(wireName: r'cover')
  BlogPostMedia? get cover;

  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'published_at')
  String? get publishedAt;

  @BuiltValueField(wireName: r'recommended_product_ids')
  BuiltList<String>? get recommendedProductIds;

  @BuiltValueField(wireName: r'related_posts')
  BuiltList<BlogPost>? get relatedPosts;

  @BuiltValueField(wireName: r'seo')
  SEO? get seo;

  @BuiltValueField(wireName: r'slug')
  String? get slug;

  @BuiltValueField(wireName: r'snippet')
  String? get snippet;

  @BuiltValueField(wireName: r'tags')
  BuiltList<BlogTag>? get tags;

  @BuiltValueField(wireName: r'title')
  String? get title;

  BlogPost._();

  factory BlogPost([void updates(BlogPostBuilder b)]) = _$BlogPost;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BlogPostBuilder b) => b
      ..relatedPosts = ListBuilder()
      ..tags = ListBuilder();

  @BuiltValueSerializer(custom: true)
  static Serializer<BlogPost> get serializer => _$BlogPostSerializer();
}

class _$BlogPostSerializer implements PrimitiveSerializer<BlogPost> {
  @override
  final Iterable<Type> types = const [BlogPost, _$BlogPost];

  @override
  final String wireName = r'BlogPost';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BlogPost object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.category != null) {
      yield r'category';
      yield serializers.serialize(
        object.category,
        specifiedType: const FullType(BlogCategoryShort),
      );
    }
    if (object.content != null) {
      yield r'content';
      yield serializers.serialize(
        object.content,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.cover != null) {
      yield r'cover';
      yield serializers.serialize(
        object.cover,
        specifiedType: const FullType(BlogPostMedia),
      );
    }
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    if (object.publishedAt != null) {
      yield r'published_at';
      yield serializers.serialize(
        object.publishedAt,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.recommendedProductIds != null) {
      yield r'recommended_product_ids';
      yield serializers.serialize(
        object.recommendedProductIds,
        specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
      );
    }
    if (object.relatedPosts != null) {
      yield r'related_posts';
      yield serializers.serialize(
        object.relatedPosts,
        specifiedType: const FullType(BuiltList, [FullType(BlogPost)]),
      );
    }
    if (object.seo != null) {
      yield r'seo';
      yield serializers.serialize(
        object.seo,
        specifiedType: const FullType(SEO),
      );
    }
    if (object.slug != null) {
      yield r'slug';
      yield serializers.serialize(
        object.slug,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.snippet != null) {
      yield r'snippet';
      yield serializers.serialize(
        object.snippet,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.tags != null) {
      yield r'tags';
      yield serializers.serialize(
        object.tags,
        specifiedType: const FullType(BuiltList, [FullType(BlogTag)]),
      );
    }
    if (object.title != null) {
      yield r'title';
      yield serializers.serialize(
        object.title,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    BlogPost object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BlogPostBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'category':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BlogCategoryShort),
          ) as BlogCategoryShort;
          result.category.replace(valueDes);
          break;
        case r'content':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.content = valueDes;
          break;
        case r'cover':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BlogPostMedia),
          ) as BlogPostMedia;
          result.cover.replace(valueDes);
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'published_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.publishedAt = valueDes;
          break;
        case r'recommended_product_ids':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.recommendedProductIds.replace(valueDes);
          break;
        case r'related_posts':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(BlogPost)]),
          ) as BuiltList<BlogPost>;
          result.relatedPosts.replace(valueDes);
          break;
        case r'seo':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SEO),
          ) as SEO;
          result.seo.replace(valueDes);
          break;
        case r'slug':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.slug = valueDes;
          break;
        case r'snippet':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.snippet = valueDes;
          break;
        case r'tags':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(BlogTag)]),
          ) as BuiltList<BlogTag>;
          result.tags.replace(valueDes);
          break;
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.title = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BlogPost deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BlogPostBuilder();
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

