//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'ucp_models_catalog_category.g.dart';

/// UcpModelsCatalogCategory
///
/// Properties:
/// * [taxonomy] 
/// * [value] 
@BuiltValue()
abstract class UcpModelsCatalogCategory implements Built<UcpModelsCatalogCategory, UcpModelsCatalogCategoryBuilder> {
  @BuiltValueField(wireName: r'taxonomy')
  UcpModelsCatalogCategoryTaxonomyEnum? get taxonomy;
  // enum taxonomyEnum {  merchant,  };

  @BuiltValueField(wireName: r'value')
  String get value;

  UcpModelsCatalogCategory._();

  factory UcpModelsCatalogCategory([void updates(UcpModelsCatalogCategoryBuilder b)]) = _$UcpModelsCatalogCategory;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(UcpModelsCatalogCategoryBuilder b) => b
      ..taxonomy = UcpModelsCatalogCategoryTaxonomyEnum.valueOf('merchant');

  @BuiltValueSerializer(custom: true)
  static Serializer<UcpModelsCatalogCategory> get serializer => _$UcpModelsCatalogCategorySerializer();
}

class _$UcpModelsCatalogCategorySerializer implements PrimitiveSerializer<UcpModelsCatalogCategory> {
  @override
  final Iterable<Type> types = const [UcpModelsCatalogCategory, _$UcpModelsCatalogCategory];

  @override
  final String wireName = r'UcpModelsCatalogCategory';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    UcpModelsCatalogCategory object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.taxonomy != null) {
      yield r'taxonomy';
      yield serializers.serialize(
        object.taxonomy,
        specifiedType: const FullType(UcpModelsCatalogCategoryTaxonomyEnum),
      );
    }
    yield r'value';
    yield serializers.serialize(
      object.value,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    UcpModelsCatalogCategory object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required UcpModelsCatalogCategoryBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'taxonomy':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(UcpModelsCatalogCategoryTaxonomyEnum),
          ) as UcpModelsCatalogCategoryTaxonomyEnum;
          result.taxonomy = valueDes;
          break;
        case r'value':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.value = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  UcpModelsCatalogCategory deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = UcpModelsCatalogCategoryBuilder();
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

class UcpModelsCatalogCategoryTaxonomyEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'merchant')
  static const UcpModelsCatalogCategoryTaxonomyEnum merchant = _$ucpModelsCatalogCategoryTaxonomyEnum_merchant;

  static Serializer<UcpModelsCatalogCategoryTaxonomyEnum> get serializer => _$ucpModelsCatalogCategoryTaxonomyEnumSerializer;

  const UcpModelsCatalogCategoryTaxonomyEnum._(String name): super(name);

  static BuiltSet<UcpModelsCatalogCategoryTaxonomyEnum> get values => _$ucpModelsCatalogCategoryTaxonomyEnumValues;
  static UcpModelsCatalogCategoryTaxonomyEnum valueOf(String name) => _$ucpModelsCatalogCategoryTaxonomyEnumValueOf(name);
}

