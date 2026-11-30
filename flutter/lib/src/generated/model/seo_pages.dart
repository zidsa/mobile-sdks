//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/seo_page.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'seo_pages.g.dart';

/// SEO of the store pages: the merchant's value, else the default.
///
/// Properties:
/// * [blogs] 
/// * [brands] 
/// * [categories] 
/// * [faqs] 
/// * [home] 
/// * [products] 
@BuiltValue()
abstract class SeoPages implements Built<SeoPages, SeoPagesBuilder> {
  @BuiltValueField(wireName: r'blogs')
  SeoPage? get blogs;

  @BuiltValueField(wireName: r'brands')
  SeoPage? get brands;

  @BuiltValueField(wireName: r'categories')
  SeoPage? get categories;

  @BuiltValueField(wireName: r'faqs')
  SeoPage? get faqs;

  @BuiltValueField(wireName: r'home')
  SeoPage? get home;

  @BuiltValueField(wireName: r'products')
  SeoPage? get products;

  SeoPages._();

  factory SeoPages([void updates(SeoPagesBuilder b)]) = _$SeoPages;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SeoPagesBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SeoPages> get serializer => _$SeoPagesSerializer();
}

class _$SeoPagesSerializer implements PrimitiveSerializer<SeoPages> {
  @override
  final Iterable<Type> types = const [SeoPages, _$SeoPages];

  @override
  final String wireName = r'SeoPages';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SeoPages object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.blogs != null) {
      yield r'blogs';
      yield serializers.serialize(
        object.blogs,
        specifiedType: const FullType(SeoPage),
      );
    }
    if (object.brands != null) {
      yield r'brands';
      yield serializers.serialize(
        object.brands,
        specifiedType: const FullType(SeoPage),
      );
    }
    if (object.categories != null) {
      yield r'categories';
      yield serializers.serialize(
        object.categories,
        specifiedType: const FullType(SeoPage),
      );
    }
    if (object.faqs != null) {
      yield r'faqs';
      yield serializers.serialize(
        object.faqs,
        specifiedType: const FullType(SeoPage),
      );
    }
    if (object.home != null) {
      yield r'home';
      yield serializers.serialize(
        object.home,
        specifiedType: const FullType(SeoPage),
      );
    }
    if (object.products != null) {
      yield r'products';
      yield serializers.serialize(
        object.products,
        specifiedType: const FullType(SeoPage),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    SeoPages object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SeoPagesBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'blogs':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SeoPage),
          ) as SeoPage;
          result.blogs.replace(valueDes);
          break;
        case r'brands':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SeoPage),
          ) as SeoPage;
          result.brands.replace(valueDes);
          break;
        case r'categories':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SeoPage),
          ) as SeoPage;
          result.categories.replace(valueDes);
          break;
        case r'faqs':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SeoPage),
          ) as SeoPage;
          result.faqs.replace(valueDes);
          break;
        case r'home':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SeoPage),
          ) as SeoPage;
          result.home.replace(valueDes);
          break;
        case r'products':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SeoPage),
          ) as SeoPage;
          result.products.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SeoPages deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SeoPagesBuilder();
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

