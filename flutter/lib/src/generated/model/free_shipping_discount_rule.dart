//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:zid_mobile_sdks/src/generated/model/free_shipping_subtotal_condition.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'free_shipping_discount_rule.g.dart';

/// FreeShippingDiscountRule
///
/// Properties:
/// * [code] 
/// * [shippingCitiesCondition] 
/// * [subtotalCondition] 
@BuiltValue()
abstract class FreeShippingDiscountRule implements Built<FreeShippingDiscountRule, FreeShippingDiscountRuleBuilder> {
  @BuiltValueField(wireName: r'code')
  String? get code;

  @BuiltValueField(wireName: r'shipping_cities_condition')
  BuiltList<BuiltMap<String, JsonObject?>?>? get shippingCitiesCondition;

  @BuiltValueField(wireName: r'subtotal_condition')
  FreeShippingSubtotalCondition? get subtotalCondition;

  FreeShippingDiscountRule._();

  factory FreeShippingDiscountRule([void updates(FreeShippingDiscountRuleBuilder b)]) = _$FreeShippingDiscountRule;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(FreeShippingDiscountRuleBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<FreeShippingDiscountRule> get serializer => _$FreeShippingDiscountRuleSerializer();
}

class _$FreeShippingDiscountRuleSerializer implements PrimitiveSerializer<FreeShippingDiscountRule> {
  @override
  final Iterable<Type> types = const [FreeShippingDiscountRule, _$FreeShippingDiscountRule];

  @override
  final String wireName = r'FreeShippingDiscountRule';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    FreeShippingDiscountRule object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.code != null) {
      yield r'code';
      yield serializers.serialize(
        object.code,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.shippingCitiesCondition != null) {
      yield r'shipping_cities_condition';
      yield serializers.serialize(
        object.shippingCitiesCondition,
        specifiedType: const FullType.nullable(BuiltList, [FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
      );
    }
    if (object.subtotalCondition != null) {
      yield r'subtotal_condition';
      yield serializers.serialize(
        object.subtotalCondition,
        specifiedType: const FullType(FreeShippingSubtotalCondition),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    FreeShippingDiscountRule object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required FreeShippingDiscountRuleBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.code = valueDes;
          break;
        case r'shipping_cities_condition':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
          ) as BuiltList<BuiltMap<String, JsonObject?>?>?;
          if (valueDes == null) continue;
          result.shippingCitiesCondition.replace(valueDes);
          break;
        case r'subtotal_condition':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(FreeShippingSubtotalCondition),
          ) as FreeShippingSubtotalCondition;
          result.subtotalCondition.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  FreeShippingDiscountRule deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = FreeShippingDiscountRuleBuilder();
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

