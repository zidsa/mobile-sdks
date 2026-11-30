//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'free_shipping_subtotal_condition.g.dart';

/// FreeShippingSubtotalCondition
///
/// Properties:
/// * [cartTotal] 
/// * [max] 
/// * [maxString] 
/// * [min] 
/// * [minString] 
/// * [productsSubtotal] 
/// * [productsSubtotalPercentageFromMin] 
/// * [remaining] 
/// * [status] 
@BuiltValue()
abstract class FreeShippingSubtotalCondition implements Built<FreeShippingSubtotalCondition, FreeShippingSubtotalConditionBuilder> {
  @BuiltValueField(wireName: r'cart_total')
  num? get cartTotal;

  @BuiltValueField(wireName: r'max')
  num? get max;

  @BuiltValueField(wireName: r'max_string')
  String? get maxString;

  @BuiltValueField(wireName: r'min')
  num? get min;

  @BuiltValueField(wireName: r'min_string')
  String? get minString;

  @BuiltValueField(wireName: r'products_subtotal')
  num? get productsSubtotal;

  @BuiltValueField(wireName: r'products_subtotal_percentage_from_min')
  int? get productsSubtotalPercentageFromMin;

  @BuiltValueField(wireName: r'remaining')
  num? get remaining;

  @BuiltValueField(wireName: r'status')
  String? get status;

  FreeShippingSubtotalCondition._();

  factory FreeShippingSubtotalCondition([void updates(FreeShippingSubtotalConditionBuilder b)]) = _$FreeShippingSubtotalCondition;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(FreeShippingSubtotalConditionBuilder b) => b
      ..cartTotal = 0
      ..productsSubtotal = 0;

  @BuiltValueSerializer(custom: true)
  static Serializer<FreeShippingSubtotalCondition> get serializer => _$FreeShippingSubtotalConditionSerializer();
}

class _$FreeShippingSubtotalConditionSerializer implements PrimitiveSerializer<FreeShippingSubtotalCondition> {
  @override
  final Iterable<Type> types = const [FreeShippingSubtotalCondition, _$FreeShippingSubtotalCondition];

  @override
  final String wireName = r'FreeShippingSubtotalCondition';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    FreeShippingSubtotalCondition object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.cartTotal != null) {
      yield r'cart_total';
      yield serializers.serialize(
        object.cartTotal,
        specifiedType: const FullType(num),
      );
    }
    if (object.max != null) {
      yield r'max';
      yield serializers.serialize(
        object.max,
        specifiedType: const FullType.nullable(num),
      );
    }
    if (object.maxString != null) {
      yield r'max_string';
      yield serializers.serialize(
        object.maxString,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.min != null) {
      yield r'min';
      yield serializers.serialize(
        object.min,
        specifiedType: const FullType.nullable(num),
      );
    }
    if (object.minString != null) {
      yield r'min_string';
      yield serializers.serialize(
        object.minString,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.productsSubtotal != null) {
      yield r'products_subtotal';
      yield serializers.serialize(
        object.productsSubtotal,
        specifiedType: const FullType(num),
      );
    }
    if (object.productsSubtotalPercentageFromMin != null) {
      yield r'products_subtotal_percentage_from_min';
      yield serializers.serialize(
        object.productsSubtotalPercentageFromMin,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.remaining != null) {
      yield r'remaining';
      yield serializers.serialize(
        object.remaining,
        specifiedType: const FullType.nullable(num),
      );
    }
    if (object.status != null) {
      yield r'status';
      yield serializers.serialize(
        object.status,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    FreeShippingSubtotalCondition object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required FreeShippingSubtotalConditionBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'cart_total':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.cartTotal = valueDes;
          break;
        case r'max':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.max = valueDes;
          break;
        case r'max_string':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.maxString = valueDes;
          break;
        case r'min':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.min = valueDes;
          break;
        case r'min_string':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.minString = valueDes;
          break;
        case r'products_subtotal':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.productsSubtotal = valueDes;
          break;
        case r'products_subtotal_percentage_from_min':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.productsSubtotalPercentageFromMin = valueDes;
          break;
        case r'remaining':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.remaining = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.status = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  FreeShippingSubtotalCondition deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = FreeShippingSubtotalConditionBuilder();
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

