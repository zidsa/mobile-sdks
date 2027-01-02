//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/volume_discount_nudge.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'volume_discount_tier.g.dart';

/// VolumeDiscountTier
///
/// Properties:
/// * [discountPercentage] 
/// * [nudge] 
/// * [quantity] 
/// * [setPriceAfterString] 
/// * [setPriceBeforeString] 
@BuiltValue()
abstract class VolumeDiscountTier implements Built<VolumeDiscountTier, VolumeDiscountTierBuilder> {
  @BuiltValueField(wireName: r'discount_percentage')
  num get discountPercentage;

  @BuiltValueField(wireName: r'nudge')
  VolumeDiscountNudge? get nudge;

  @BuiltValueField(wireName: r'quantity')
  int get quantity;

  @BuiltValueField(wireName: r'set_price_after_string')
  String get setPriceAfterString;

  @BuiltValueField(wireName: r'set_price_before_string')
  String get setPriceBeforeString;

  VolumeDiscountTier._();

  factory VolumeDiscountTier([void updates(VolumeDiscountTierBuilder b)]) = _$VolumeDiscountTier;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(VolumeDiscountTierBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<VolumeDiscountTier> get serializer => _$VolumeDiscountTierSerializer();
}

class _$VolumeDiscountTierSerializer implements PrimitiveSerializer<VolumeDiscountTier> {
  @override
  final Iterable<Type> types = const [VolumeDiscountTier, _$VolumeDiscountTier];

  @override
  final String wireName = r'VolumeDiscountTier';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    VolumeDiscountTier object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'discount_percentage';
    yield serializers.serialize(
      object.discountPercentage,
      specifiedType: const FullType(num),
    );
    if (object.nudge != null) {
      yield r'nudge';
      yield serializers.serialize(
        object.nudge,
        specifiedType: const FullType(VolumeDiscountNudge),
      );
    }
    yield r'quantity';
    yield serializers.serialize(
      object.quantity,
      specifiedType: const FullType(int),
    );
    yield r'set_price_after_string';
    yield serializers.serialize(
      object.setPriceAfterString,
      specifiedType: const FullType(String),
    );
    yield r'set_price_before_string';
    yield serializers.serialize(
      object.setPriceBeforeString,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    VolumeDiscountTier object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required VolumeDiscountTierBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'discount_percentage':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.discountPercentage = valueDes;
          break;
        case r'nudge':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(VolumeDiscountNudge),
          ) as VolumeDiscountNudge;
          result.nudge.replace(valueDes);
          break;
        case r'quantity':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.quantity = valueDes;
          break;
        case r'set_price_after_string':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.setPriceAfterString = valueDes;
          break;
        case r'set_price_before_string':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.setPriceBeforeString = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  VolumeDiscountTier deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = VolumeDiscountTierBuilder();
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

