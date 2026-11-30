//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/gifting_product_category.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'gifting_categories.g.dart';

/// GiftingCategories
///
/// Properties:
/// * [categories] 
@BuiltValue()
abstract class GiftingCategories implements Built<GiftingCategories, GiftingCategoriesBuilder> {
  @BuiltValueField(wireName: r'categories')
  BuiltList<GiftingProductCategory>? get categories;

  GiftingCategories._();

  factory GiftingCategories([void updates(GiftingCategoriesBuilder b)]) = _$GiftingCategories;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(GiftingCategoriesBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<GiftingCategories> get serializer => _$GiftingCategoriesSerializer();
}

class _$GiftingCategoriesSerializer implements PrimitiveSerializer<GiftingCategories> {
  @override
  final Iterable<Type> types = const [GiftingCategories, _$GiftingCategories];

  @override
  final String wireName = r'GiftingCategories';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    GiftingCategories object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.categories != null) {
      yield r'categories';
      yield serializers.serialize(
        object.categories,
        specifiedType: const FullType(BuiltList, [FullType(GiftingProductCategory)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    GiftingCategories object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required GiftingCategoriesBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'categories':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(GiftingProductCategory)]),
          ) as BuiltList<GiftingProductCategory>;
          result.categories.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  GiftingCategories deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GiftingCategoriesBuilder();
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

