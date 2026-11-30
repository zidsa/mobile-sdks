//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/loyalty_points_config.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'referrer_reward_config.g.dart';

/// Referrer-side reward block of a referral program.  Mirrors ``ReferrerRewardSchema`` from the extension-backend.
///
/// Properties:
/// * [enabled] 
/// * [maxAmount] 
/// * [maxPerReferee] 
/// * [maxTotal] 
/// * [pointsConfig] 
/// * [rate] 
/// * [rateType] 
/// * [type] 
@BuiltValue()
abstract class ReferrerRewardConfig implements Built<ReferrerRewardConfig, ReferrerRewardConfigBuilder> {
  @BuiltValueField(wireName: r'enabled')
  bool? get enabled;

  @BuiltValueField(wireName: r'max_amount')
  String? get maxAmount;

  @BuiltValueField(wireName: r'max_per_referee')
  int? get maxPerReferee;

  @BuiltValueField(wireName: r'max_total')
  int? get maxTotal;

  @BuiltValueField(wireName: r'points_config')
  LoyaltyPointsConfig? get pointsConfig;

  @BuiltValueField(wireName: r'rate')
  String? get rate;

  @BuiltValueField(wireName: r'rate_type')
  ReferrerRewardConfigRateTypeEnum? get rateType;
  // enum rateTypeEnum {  percentage,  fixed,  };

  @BuiltValueField(wireName: r'type')
  ReferrerRewardConfigTypeEnum? get type;
  // enum typeEnum {  loyalty_points,  wallet_cashback,  };

  ReferrerRewardConfig._();

  factory ReferrerRewardConfig([void updates(ReferrerRewardConfigBuilder b)]) = _$ReferrerRewardConfig;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ReferrerRewardConfigBuilder b) => b
      ..enabled = true;

  @BuiltValueSerializer(custom: true)
  static Serializer<ReferrerRewardConfig> get serializer => _$ReferrerRewardConfigSerializer();
}

class _$ReferrerRewardConfigSerializer implements PrimitiveSerializer<ReferrerRewardConfig> {
  @override
  final Iterable<Type> types = const [ReferrerRewardConfig, _$ReferrerRewardConfig];

  @override
  final String wireName = r'ReferrerRewardConfig';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ReferrerRewardConfig object, {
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
    if (object.maxPerReferee != null) {
      yield r'max_per_referee';
      yield serializers.serialize(
        object.maxPerReferee,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.maxTotal != null) {
      yield r'max_total';
      yield serializers.serialize(
        object.maxTotal,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.pointsConfig != null) {
      yield r'points_config';
      yield serializers.serialize(
        object.pointsConfig,
        specifiedType: const FullType(LoyaltyPointsConfig),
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
        specifiedType: const FullType.nullable(ReferrerRewardConfigRateTypeEnum),
      );
    }
    if (object.type != null) {
      yield r'type';
      yield serializers.serialize(
        object.type,
        specifiedType: const FullType.nullable(ReferrerRewardConfigTypeEnum),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ReferrerRewardConfig object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ReferrerRewardConfigBuilder result,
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
        case r'max_per_referee':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.maxPerReferee = valueDes;
          break;
        case r'max_total':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.maxTotal = valueDes;
          break;
        case r'points_config':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(LoyaltyPointsConfig),
          ) as LoyaltyPointsConfig;
          result.pointsConfig.replace(valueDes);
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
            specifiedType: const FullType.nullable(ReferrerRewardConfigRateTypeEnum),
          ) as ReferrerRewardConfigRateTypeEnum?;
          if (valueDes == null) continue;
          result.rateType = valueDes;
          break;
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(ReferrerRewardConfigTypeEnum),
          ) as ReferrerRewardConfigTypeEnum?;
          if (valueDes == null) continue;
          result.type = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ReferrerRewardConfig deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ReferrerRewardConfigBuilder();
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

class ReferrerRewardConfigRateTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'percentage')
  static const ReferrerRewardConfigRateTypeEnum percentage = _$referrerRewardConfigRateTypeEnum_percentage;
  @BuiltValueEnumConst(wireName: r'fixed')
  static const ReferrerRewardConfigRateTypeEnum fixed = _$referrerRewardConfigRateTypeEnum_fixed;

  static Serializer<ReferrerRewardConfigRateTypeEnum> get serializer => _$referrerRewardConfigRateTypeEnumSerializer;

  const ReferrerRewardConfigRateTypeEnum._(String name): super(name);

  static BuiltSet<ReferrerRewardConfigRateTypeEnum> get values => _$referrerRewardConfigRateTypeEnumValues;
  static ReferrerRewardConfigRateTypeEnum valueOf(String name) => _$referrerRewardConfigRateTypeEnumValueOf(name);
}

class ReferrerRewardConfigTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'loyalty_points')
  static const ReferrerRewardConfigTypeEnum loyaltyPoints = _$referrerRewardConfigTypeEnum_loyaltyPoints;
  @BuiltValueEnumConst(wireName: r'wallet_cashback')
  static const ReferrerRewardConfigTypeEnum walletCashback = _$referrerRewardConfigTypeEnum_walletCashback;

  static Serializer<ReferrerRewardConfigTypeEnum> get serializer => _$referrerRewardConfigTypeEnumSerializer;

  const ReferrerRewardConfigTypeEnum._(String name): super(name);

  static BuiltSet<ReferrerRewardConfigTypeEnum> get values => _$referrerRewardConfigTypeEnumValues;
  static ReferrerRewardConfigTypeEnum valueOf(String name) => _$referrerRewardConfigTypeEnumValueOf(name);
}

