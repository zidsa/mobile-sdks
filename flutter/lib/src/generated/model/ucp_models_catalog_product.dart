//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/price_range.dart';
import 'package:zid_mobile_sdks/src/generated/model/description.dart';
import 'package:zid_mobile_sdks/src/generated/model/variant.dart';
import 'package:built_collection/built_collection.dart';
import 'package:zid_mobile_sdks/src/generated/model/rating.dart';
import 'package:zid_mobile_sdks/src/generated/model/ucp_models_catalog_category.dart';
import 'package:zid_mobile_sdks/src/generated/model/media.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'ucp_models_catalog_product.g.dart';

/// UcpModelsCatalogProduct
///
/// Properties:
/// * [categories] 
/// * [description] 
/// * [handle] 
/// * [id] 
/// * [media] 
/// * [priceRange] 
/// * [rating] 
/// * [title] 
/// * [url] 
/// * [variants] 
@BuiltValue()
abstract class UcpModelsCatalogProduct implements Built<UcpModelsCatalogProduct, UcpModelsCatalogProductBuilder> {
  @BuiltValueField(wireName: r'categories')
  BuiltList<UcpModelsCatalogCategory>? get categories;

  @BuiltValueField(wireName: r'description')
  Description get description;

  @BuiltValueField(wireName: r'handle')
  String get handle;

  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'media')
  BuiltList<Media>? get media;

  @BuiltValueField(wireName: r'price_range')
  PriceRange get priceRange;

  @BuiltValueField(wireName: r'rating')
  Rating? get rating;

  @BuiltValueField(wireName: r'title')
  String get title;

  @BuiltValueField(wireName: r'url')
  String get url;

  @BuiltValueField(wireName: r'variants')
  BuiltList<Variant> get variants;

  UcpModelsCatalogProduct._();

  factory UcpModelsCatalogProduct([void updates(UcpModelsCatalogProductBuilder b)]) = _$UcpModelsCatalogProduct;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(UcpModelsCatalogProductBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<UcpModelsCatalogProduct> get serializer => _$UcpModelsCatalogProductSerializer();
}

class _$UcpModelsCatalogProductSerializer implements PrimitiveSerializer<UcpModelsCatalogProduct> {
  @override
  final Iterable<Type> types = const [UcpModelsCatalogProduct, _$UcpModelsCatalogProduct];

  @override
  final String wireName = r'UcpModelsCatalogProduct';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    UcpModelsCatalogProduct object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.categories != null) {
      yield r'categories';
      yield serializers.serialize(
        object.categories,
        specifiedType: const FullType.nullable(BuiltList, [FullType(UcpModelsCatalogCategory)]),
      );
    }
    yield r'description';
    yield serializers.serialize(
      object.description,
      specifiedType: const FullType(Description),
    );
    yield r'handle';
    yield serializers.serialize(
      object.handle,
      specifiedType: const FullType(String),
    );
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    if (object.media != null) {
      yield r'media';
      yield serializers.serialize(
        object.media,
        specifiedType: const FullType.nullable(BuiltList, [FullType(Media)]),
      );
    }
    yield r'price_range';
    yield serializers.serialize(
      object.priceRange,
      specifiedType: const FullType(PriceRange),
    );
    if (object.rating != null) {
      yield r'rating';
      yield serializers.serialize(
        object.rating,
        specifiedType: const FullType(Rating),
      );
    }
    yield r'title';
    yield serializers.serialize(
      object.title,
      specifiedType: const FullType(String),
    );
    yield r'url';
    yield serializers.serialize(
      object.url,
      specifiedType: const FullType(String),
    );
    yield r'variants';
    yield serializers.serialize(
      object.variants,
      specifiedType: const FullType(BuiltList, [FullType(Variant)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    UcpModelsCatalogProduct object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required UcpModelsCatalogProductBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'categories':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(UcpModelsCatalogCategory)]),
          ) as BuiltList<UcpModelsCatalogCategory>?;
          if (valueDes == null) continue;
          result.categories.replace(valueDes);
          break;
        case r'description':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Description),
          ) as Description;
          result.description.replace(valueDes);
          break;
        case r'handle':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.handle = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'media':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(Media)]),
          ) as BuiltList<Media>?;
          if (valueDes == null) continue;
          result.media.replace(valueDes);
          break;
        case r'price_range':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(PriceRange),
          ) as PriceRange;
          result.priceRange.replace(valueDes);
          break;
        case r'rating':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Rating),
          ) as Rating;
          result.rating.replace(valueDes);
          break;
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.title = valueDes;
          break;
        case r'url':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.url = valueDes;
          break;
        case r'variants':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(Variant)]),
          ) as BuiltList<Variant>;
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
  UcpModelsCatalogProduct deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = UcpModelsCatalogProductBuilder();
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

