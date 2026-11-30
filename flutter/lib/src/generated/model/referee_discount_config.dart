//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'referee_discount_config.g.dart';

/// Referee at-checkout discount block of a referral program.  Mirrors ``RefereeDiscountSchema`` from the extension-backend.
///
/// Properties:
/// * [enabled] 
/// * [maxAmount] 
/// * [rate] 
/// * [rateType] 
@BuiltValue()
abstract class RefereeDiscountConfig implements Built<RefereeDiscountConfig, RefereeDiscountConfigBuilder> {
  @BuiltValueField(wireName: r'enabled')
  bool? get enabled;

  @BuiltValueField(wireName: r'max_amount')
  String? get maxAmount;

  @BuiltValueField(wireName: r'rate')
  String? get rate;

  @BuiltValueField(wireName: r'rate_type')
  RefereeDiscountConfigRateTypeEnum? get rateType;
  // enum rateTypeEnum {  percentage,  fixed,  };

  RefereeDiscountConfig._();

  factory RefereeDiscountConfig([void updates(RefereeDiscountConfigBuilder b)]) = _$RefereeDiscountConfig;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RefereeDiscountConfigBuilder b) => b
      ..enabled = false;

  @BuiltValueSerializer(custom: true)
  static Serializer<RefereeDiscountConfig> get serializer => _$RefereeDiscountConfigSerializer();
}

class _$RefereeDiscountConfigSerializer implements PrimitiveSerializer<RefereeDiscountConfig> {
  @override
  final Iterable<Type> types = const [RefereeDiscountConfig, _$RefereeDiscountConfig];

  @override
  final String wireName = r'RefereeDiscountConfig';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RefereeDiscountConfig object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.enabled != null) {
      yield r'enabled';
      yield serializers.serialize(
        object.enabled,
        specifiedType: const FullType(bool),
      );
    }
    if (object.maxAmount != null) {
      yield r'max_amount';
      yield serializers.serialize(
        object.maxAmount,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.rate != null) {
      yield r'rate';
      yield serializers.serialize(
        object.rate,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.rateType != null) {
      yield r'rate_type';
      yield serializers.serialize(
        object.rateType,
        specifiedType: const FullType.nullable(RefereeDiscountConfigRateTypeEnum),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    RefereeDiscountConfig object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RefereeDiscountConfigBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.enabled = valueDes;
          break;
        case r'max_amount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.maxAmount = valueDes;
          break;
        case r'rate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.rate = valueDes;
          break;
        case r'rate_type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(RefereeDiscountConfigRateTypeEnum),
          ) as RefereeDiscountConfigRateTypeEnum?;
          if (valueDes == null) continue;
          result.rateType = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RefereeDiscountConfig deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RefereeDiscountConfigBuilder();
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

class RefereeDiscountConfigRateTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'percentage')
  static const RefereeDiscountConfigRateTypeEnum percentage = _$refereeDiscountConfigRateTypeEnum_percentage;
  @BuiltValueEnumConst(wireName: r'fixed')
  static const RefereeDiscountConfigRateTypeEnum fixed = _$refereeDiscountConfigRateTypeEnum_fixed;

  static Serializer<RefereeDiscountConfigRateTypeEnum> get serializer => _$refereeDiscountConfigRateTypeEnumSerializer;

  const RefereeDiscountConfigRateTypeEnum._(String name): super(name);

  static BuiltSet<RefereeDiscountConfigRateTypeEnum> get values => _$refereeDiscountConfigRateTypeEnumValues;
  static RefereeDiscountConfigRateTypeEnum valueOf(String name) => _$refereeDiscountConfigRateTypeEnumValueOf(name);
}

