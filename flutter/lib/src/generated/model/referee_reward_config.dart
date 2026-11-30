//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/loyalty_points_config.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'referee_reward_config.g.dart';

/// Referee-side reward block of a referral program.  Mirrors ``RefereeRewardSchema`` from the extension-backend.
///
/// Properties:
/// * [enabled] 
/// * [maxAmount] 
/// * [pointsConfig] 
/// * [rate] 
/// * [rateType] 
/// * [type] 
@BuiltValue()
abstract class RefereeRewardConfig implements Built<RefereeRewardConfig, RefereeRewardConfigBuilder> {
  @BuiltValueField(wireName: r'enabled')
  bool? get enabled;

  @BuiltValueField(wireName: r'max_amount')
  String? get maxAmount;

  @BuiltValueField(wireName: r'points_config')
  LoyaltyPointsConfig? get pointsConfig;

  @BuiltValueField(wireName: r'rate')
  String? get rate;

  @BuiltValueField(wireName: r'rate_type')
  RefereeRewardConfigRateTypeEnum? get rateType;
  // enum rateTypeEnum {  percentage,  fixed,  };

  @BuiltValueField(wireName: r'type')
  RefereeRewardConfigTypeEnum? get type;
  // enum typeEnum {  loyalty_points,  wallet_cashback,  };

  RefereeRewardConfig._();

  factory RefereeRewardConfig([void updates(RefereeRewardConfigBuilder b)]) = _$RefereeRewardConfig;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RefereeRewardConfigBuilder b) => b
      ..enabled = false;

  @BuiltValueSerializer(custom: true)
  static Serializer<RefereeRewardConfig> get serializer => _$RefereeRewardConfigSerializer();
}

class _$RefereeRewardConfigSerializer implements PrimitiveSerializer<RefereeRewardConfig> {
  @override
  final Iterable<Type> types = const [RefereeRewardConfig, _$RefereeRewardConfig];

  @override
  final String wireName = r'RefereeRewardConfig';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RefereeRewardConfig object, {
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
        specifiedType: const FullType.nullable(RefereeRewardConfigRateTypeEnum),
      );
    }
    if (object.type != null) {
      yield r'type';
      yield serializers.serialize(
        object.type,
        specifiedType: const FullType.nullable(RefereeRewardConfigTypeEnum),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    RefereeRewardConfig object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RefereeRewardConfigBuilder result,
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
            specifiedType: const FullType.nullable(RefereeRewardConfigRateTypeEnum),
          ) as RefereeRewardConfigRateTypeEnum?;
          if (valueDes == null) continue;
          result.rateType = valueDes;
          break;
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(RefereeRewardConfigTypeEnum),
          ) as RefereeRewardConfigTypeEnum?;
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
  RefereeRewardConfig deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RefereeRewardConfigBuilder();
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

class RefereeRewardConfigRateTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'percentage')
  static const RefereeRewardConfigRateTypeEnum percentage = _$refereeRewardConfigRateTypeEnum_percentage;
  @BuiltValueEnumConst(wireName: r'fixed')
  static const RefereeRewardConfigRateTypeEnum fixed = _$refereeRewardConfigRateTypeEnum_fixed;

  static Serializer<RefereeRewardConfigRateTypeEnum> get serializer => _$refereeRewardConfigRateTypeEnumSerializer;

  const RefereeRewardConfigRateTypeEnum._(String name): super(name);

  static BuiltSet<RefereeRewardConfigRateTypeEnum> get values => _$refereeRewardConfigRateTypeEnumValues;
  static RefereeRewardConfigRateTypeEnum valueOf(String name) => _$refereeRewardConfigRateTypeEnumValueOf(name);
}

class RefereeRewardConfigTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'loyalty_points')
  static const RefereeRewardConfigTypeEnum loyaltyPoints = _$refereeRewardConfigTypeEnum_loyaltyPoints;
  @BuiltValueEnumConst(wireName: r'wallet_cashback')
  static const RefereeRewardConfigTypeEnum walletCashback = _$refereeRewardConfigTypeEnum_walletCashback;

  static Serializer<RefereeRewardConfigTypeEnum> get serializer => _$refereeRewardConfigTypeEnumSerializer;

  const RefereeRewardConfigTypeEnum._(String name): super(name);

  static BuiltSet<RefereeRewardConfigTypeEnum> get values => _$refereeRewardConfigTypeEnumValues;
  static RefereeRewardConfigTypeEnum valueOf(String name) => _$refereeRewardConfigTypeEnumValueOf(name);
}

