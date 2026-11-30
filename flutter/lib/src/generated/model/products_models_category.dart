//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:zid_mobile_sdks/src/generated/model/meta_field.dart';
import 'package:zid_mobile_sdks/src/generated/model/seo.dart';
import 'package:zid_mobile_sdks/src/generated/model/paginated_products.dart';
import 'package:zid_mobile_sdks/src/generated/model/category_meta.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'products_models_category.g.dart';

/// ProductsModelsCategory
///
/// Properties:
/// * [coverImage] 
/// * [description] 
/// * [displayOrder] 
/// * [id] 
/// * [image] 
/// * [imageFullSize] 
/// * [imgAltText] 
/// * [isPublished] 
/// * [meta] 
/// * [metafields] 
/// * [name] 
/// * [parentCategory] 
/// * [parentId] 
/// * [products] 
/// * [productsCount] 
/// * [seo] 
/// * [slug] 
/// * [subCategories] 
/// * [url] 
@BuiltValue()
abstract class ProductsModelsCategory implements Built<ProductsModelsCategory, ProductsModelsCategoryBuilder> {
  @BuiltValueField(wireName: r'cover_image')
  String? get coverImage;

  @BuiltValueField(wireName: r'description')
  String? get description;

  @BuiltValueField(wireName: r'display_order')
  int? get displayOrder;

  @BuiltValueField(wireName: r'id')
  int get id;

  @BuiltValueField(wireName: r'image')
  String? get image;

  @BuiltValueField(wireName: r'image_full_size')
  String? get imageFullSize;

  @BuiltValueField(wireName: r'img_alt_text')
  String? get imgAltText;

  @BuiltValueField(wireName: r'is_published')
  bool? get isPublished;

  @BuiltValueField(wireName: r'meta')
  CategoryMeta? get meta;

  @BuiltValueField(wireName: r'metafields')
  BuiltList<MetaField>? get metafields;

  @BuiltValueField(wireName: r'name')
  String? get name;

  @BuiltValueField(wireName: r'parent_category')
  ProductsModelsCategory? get parentCategory;

  @BuiltValueField(wireName: r'parent_id')
  int? get parentId;

  @BuiltValueField(wireName: r'products')
  PaginatedProducts? get products;

  @BuiltValueField(wireName: r'products_count')
  int? get productsCount;

  @BuiltValueField(wireName: r'seo')
  SEO? get seo;

  @BuiltValueField(wireName: r'slug')
  String? get slug;

  @BuiltValueField(wireName: r'sub_categories')
  BuiltList<ProductsModelsCategory>? get subCategories;

  @BuiltValueField(wireName: r'url')
  String? get url;

  ProductsModelsCategory._();

  factory ProductsModelsCategory([void updates(ProductsModelsCategoryBuilder b)]) = _$ProductsModelsCategory;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ProductsModelsCategoryBuilder b) => b
      ..productsCount = 0;

  @BuiltValueSerializer(custom: true)
  static Serializer<ProductsModelsCategory> get serializer => _$ProductsModelsCategorySerializer();
}

class _$ProductsModelsCategorySerializer implements PrimitiveSerializer<ProductsModelsCategory> {
  @override
  final Iterable<Type> types = const [ProductsModelsCategory, _$ProductsModelsCategory];

  @override
  final String wireName = r'ProductsModelsCategory';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ProductsModelsCategory object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.coverImage != null) {
      yield r'cover_image';
      yield serializers.serialize(
        object.coverImage,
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
    if (object.displayOrder != null) {
      yield r'display_order';
      yield serializers.serialize(
        object.displayOrder,
        specifiedType: const FullType.nullable(int),
      );
    }
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(int),
    );
    if (object.image != null) {
      yield r'image';
      yield serializers.serialize(
        object.image,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.imageFullSize != null) {
      yield r'image_full_size';
      yield serializers.serialize(
        object.imageFullSize,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.imgAltText != null) {
      yield r'img_alt_text';
      yield serializers.serialize(
        object.imgAltText,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.isPublished != null) {
      yield r'is_published';
      yield serializers.serialize(
        object.isPublished,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.meta != null) {
      yield r'meta';
      yield serializers.serialize(
        object.meta,
        specifiedType: const FullType(CategoryMeta),
      );
    }
    if (object.metafields != null) {
      yield r'metafields';
      yield serializers.serialize(
        object.metafields,
        specifiedType: const FullType(BuiltList, [FullType(MetaField)]),
      );
    }
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.parentCategory != null) {
      yield r'parent_category';
      yield serializers.serialize(
        object.parentCategory,
        specifiedType: const FullType(ProductsModelsCategory),
      );
    }
    if (object.parentId != null) {
      yield r'parent_id';
      yield serializers.serialize(
        object.parentId,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.products != null) {
      yield r'products';
      yield serializers.serialize(
        object.products,
        specifiedType: const FullType(PaginatedProducts),
      );
    }
    if (object.productsCount != null) {
      yield r'products_count';
      yield serializers.serialize(
        object.productsCount,
        specifiedType: const FullType(int),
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
    if (object.subCategories != null) {
      yield r'sub_categories';
      yield serializers.serialize(
        object.subCategories,
        specifiedType: const FullType(BuiltList, [FullType(ProductsModelsCategory)]),
      );
    }
    if (object.url != null) {
      yield r'url';
      yield serializers.serialize(
        object.url,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ProductsModelsCategory object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ProductsModelsCategoryBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'cover_image':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.coverImage = valueDes;
          break;
        case r'description':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.description = valueDes;
          break;
        case r'display_order':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.displayOrder = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.id = valueDes;
          break;
        case r'image':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.image = valueDes;
          break;
        case r'image_full_size':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.imageFullSize = valueDes;
          break;
        case r'img_alt_text':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.imgAltText = valueDes;
          break;
        case r'is_published':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isPublished = valueDes;
          break;
        case r'meta':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(CategoryMeta),
          ) as CategoryMeta;
          result.meta.replace(valueDes);
          break;
        case r'metafields':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(MetaField)]),
          ) as BuiltList<MetaField>;
          result.metafields.replace(valueDes);
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.name = valueDes;
          break;
        case r'parent_category':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ProductsModelsCategory),
          ) as ProductsModelsCategory;
          result.parentCategory.replace(valueDes);
          break;
        case r'parent_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.parentId = valueDes;
          break;
        case r'products':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(PaginatedProducts),
          ) as PaginatedProducts;
          result.products.replace(valueDes);
          break;
        case r'products_count':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.productsCount = valueDes;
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
        case r'sub_categories':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(ProductsModelsCategory)]),
          ) as BuiltList<ProductsModelsCategory>;
          result.subCategories.replace(valueDes);
          break;
        case r'url':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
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
  ProductsModelsCategory deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ProductsModelsCategoryBuilder();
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

