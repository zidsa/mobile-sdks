//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'body_get_product_variant_by_attributes_products_product_id_options_post.g.dart';

/// BodyGetProductVariantByAttributesProductsProductIdOptionsPost
///
/// Properties:
/// * [attributes] 
/// * [inputFields] 
/// * [optionFields] 
@BuiltValue()
abstract class BodyGetProductVariantByAttributesProductsProductIdOptionsPost implements Built<BodyGetProductVariantByAttributesProductsProductIdOptionsPost, BodyGetProductVariantByAttributesProductsProductIdOptionsPostBuilder> {
  @BuiltValueField(wireName: r'attributes')
  BuiltMap<String, String>? get attributes;

  @BuiltValueField(wireName: r'input_fields')
  BuiltList<String>? get inputFields;

  @BuiltValueField(wireName: r'option_fields')
  BuiltMap<String, JsonObject?>? get optionFields;

  BodyGetProductVariantByAttributesProductsProductIdOptionsPost._();

  factory BodyGetProductVariantByAttributesProductsProductIdOptionsPost([void updates(BodyGetProductVariantByAttributesProductsProductIdOptionsPostBuilder b)]) = _$BodyGetProductVariantByAttributesProductsProductIdOptionsPost;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BodyGetProductVariantByAttributesProductsProductIdOptionsPostBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BodyGetProductVariantByAttributesProductsProductIdOptionsPost> get serializer => _$BodyGetProductVariantByAttributesProductsProductIdOptionsPostSerializer();
}

class _$BodyGetProductVariantByAttributesProductsProductIdOptionsPostSerializer implements PrimitiveSerializer<BodyGetProductVariantByAttributesProductsProductIdOptionsPost> {
  @override
  final Iterable<Type> types = const [BodyGetProductVariantByAttributesProductsProductIdOptionsPost, _$BodyGetProductVariantByAttributesProductsProductIdOptionsPost];

  @override
  final String wireName = r'BodyGetProductVariantByAttributesProductsProductIdOptionsPost';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BodyGetProductVariantByAttributesProductsProductIdOptionsPost object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.attributes != null) {
      yield r'attributes';
      yield serializers.serialize(
        object.attributes,
        specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType(String)]),
      );
    }
    if (object.inputFields != null) {
      yield r'input_fields';
      yield serializers.serialize(
        object.inputFields,
        specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
      );
    }
    if (object.optionFields != null) {
      yield r'option_fields';
      yield serializers.serialize(
        object.optionFields,
        specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    BodyGetProductVariantByAttributesProductsProductIdOptionsPost object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BodyGetProductVariantByAttributesProductsProductIdOptionsPostBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'attributes':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType(String)]),
          ) as BuiltMap<String, String>?;
          if (valueDes == null) continue;
          result.attributes.replace(valueDes);
          break;
        case r'input_fields':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.inputFields.replace(valueDes);
          break;
        case r'option_fields':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>?;
          if (valueDes == null) continue;
          result.optionFields.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BodyGetProductVariantByAttributesProductsProductIdOptionsPost deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BodyGetProductVariantByAttributesProductsProductIdOptionsPostBuilder();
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

