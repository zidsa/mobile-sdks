//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'purchase_restrictions.g.dart';

/// PurchaseRestrictions
///
/// Properties:
/// * [availabilityPeriodEnd] 
/// * [availabilityPeriodStart] 
/// * [maxQuantityPerCart] 
/// * [minQuantityPerCart] 
/// * [salePricePeriodEnd] 
/// * [salePricePeriodStart] 
@BuiltValue()
abstract class PurchaseRestrictions implements Built<PurchaseRestrictions, PurchaseRestrictionsBuilder> {
  @BuiltValueField(wireName: r'availability_period_end')
  DateTime? get availabilityPeriodEnd;

  @BuiltValueField(wireName: r'availability_period_start')
  DateTime? get availabilityPeriodStart;

  @BuiltValueField(wireName: r'max_quantity_per_cart')
  int? get maxQuantityPerCart;

  @BuiltValueField(wireName: r'min_quantity_per_cart')
  int? get minQuantityPerCart;

  @BuiltValueField(wireName: r'sale_price_period_end')
  DateTime? get salePricePeriodEnd;

  @BuiltValueField(wireName: r'sale_price_period_start')
  DateTime? get salePricePeriodStart;

  PurchaseRestrictions._();

  factory PurchaseRestrictions([void updates(PurchaseRestrictionsBuilder b)]) = _$PurchaseRestrictions;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PurchaseRestrictionsBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PurchaseRestrictions> get serializer => _$PurchaseRestrictionsSerializer();
}

class _$PurchaseRestrictionsSerializer implements PrimitiveSerializer<PurchaseRestrictions> {
  @override
  final Iterable<Type> types = const [PurchaseRestrictions, _$PurchaseRestrictions];

  @override
  final String wireName = r'PurchaseRestrictions';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PurchaseRestrictions object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.availabilityPeriodEnd != null) {
      yield r'availability_period_end';
      yield serializers.serialize(
        object.availabilityPeriodEnd,
        specifiedType: const FullType.nullable(DateTime),
      );
    }
    if (object.availabilityPeriodStart != null) {
      yield r'availability_period_start';
      yield serializers.serialize(
        object.availabilityPeriodStart,
        specifiedType: const FullType.nullable(DateTime),
      );
    }
    if (object.maxQuantityPerCart != null) {
      yield r'max_quantity_per_cart';
      yield serializers.serialize(
        object.maxQuantityPerCart,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.minQuantityPerCart != null) {
      yield r'min_quantity_per_cart';
      yield serializers.serialize(
        object.minQuantityPerCart,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.salePricePeriodEnd != null) {
      yield r'sale_price_period_end';
      yield serializers.serialize(
        object.salePricePeriodEnd,
        specifiedType: const FullType.nullable(DateTime),
      );
    }
    if (object.salePricePeriodStart != null) {
      yield r'sale_price_period_start';
      yield serializers.serialize(
        object.salePricePeriodStart,
        specifiedType: const FullType.nullable(DateTime),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    PurchaseRestrictions object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PurchaseRestrictionsBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'availability_period_end':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.availabilityPeriodEnd = valueDes;
          break;
        case r'availability_period_start':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.availabilityPeriodStart = valueDes;
          break;
        case r'max_quantity_per_cart':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.maxQuantityPerCart = valueDes;
          break;
        case r'min_quantity_per_cart':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.minQuantityPerCart = valueDes;
          break;
        case r'sale_price_period_end':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.salePricePeriodEnd = valueDes;
          break;
        case r'sale_price_period_start':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.salePricePeriodStart = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PurchaseRestrictions deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PurchaseRestrictionsBuilder();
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

