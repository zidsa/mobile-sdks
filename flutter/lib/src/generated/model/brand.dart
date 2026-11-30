//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/seo.dart';
import 'package:zid_mobile_sdks/src/generated/model/paginated_products.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'brand.g.dart';

/// Public Brand payload.  Mirrors ``BrandStorefrontOutputSchema`` and ``BrandStorefrontDetailOutputSchema`` from extension-backend.
///
/// Properties:
/// * [description] 
/// * [displayName] 
/// * [id] 
/// * [logo] 
/// * [name] 
/// * [products] 
/// * [productsCount] 
/// * [seo] 
/// * [slug] 
/// * [url] 
@BuiltValue()
abstract class Brand implements Built<Brand, BrandBuilder> {
  @BuiltValueField(wireName: r'description')
  String? get description;

  @BuiltValueField(wireName: r'display_name')
  String? get displayName;

  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'logo')
  String get logo;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'products')
  PaginatedProducts? get products;

  @BuiltValueField(wireName: r'products_count')
  int? get productsCount;

  @BuiltValueField(wireName: r'seo')
  SEO? get seo;

  @BuiltValueField(wireName: r'slug')
  String get slug;

  @BuiltValueField(wireName: r'url')
  String get url;

  Brand._();

  factory Brand([void updates(BrandBuilder b)]) = _$Brand;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BrandBuilder b) => b
      ..productsCount = 0;

  @BuiltValueSerializer(custom: true)
  static Serializer<Brand> get serializer => _$BrandSerializer();
}

class _$BrandSerializer implements PrimitiveSerializer<Brand> {
  @override
  final Iterable<Type> types = const [Brand, _$Brand];

  @override
  final String wireName = r'Brand';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    Brand object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.description != null) {
      yield r'description';
      yield serializers.serialize(
        object.description,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.displayName != null) {
      yield r'display_name';
      yield serializers.serialize(
        object.displayName,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'logo';
    yield serializers.serialize(
      object.logo,
      specifiedType: const FullType(String),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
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
    yield r'slug';
    yield serializers.serialize(
      object.slug,
      specifiedType: const FullType(String),
    );
    yield r'url';
    yield serializers.serialize(
      object.url,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    Brand object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BrandBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'description':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.description = valueDes;
          break;
        case r'display_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.displayName = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'logo':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.logo = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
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
            specifiedType: const FullType(String),
          ) as String;
          result.slug = valueDes;
          break;
        case r'url':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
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
  Brand deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BrandBuilder();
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

