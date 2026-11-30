//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/referrer_reward_config.dart';
import 'package:zid_mobile_sdks/src/generated/model/referee_discount_config.dart';
import 'package:zid_mobile_sdks/src/generated/model/referee_reward_config.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'referral_program_response.g.dart';

/// Promo-relevant referral program settings for the storefront.  Mirrors ``StorefrontProgramOutputSchema`` from the extension-backend ``customer_referrals`` app.
///
/// Properties:
/// * [firstOrderOnly] 
/// * [minOrderValue] 
/// * [refereeDiscount] 
/// * [refereeReward] 
/// * [referrerReward] 
@BuiltValue()
abstract class ReferralProgramResponse implements Built<ReferralProgramResponse, ReferralProgramResponseBuilder> {
  @BuiltValueField(wireName: r'first_order_only')
  bool? get firstOrderOnly;

  @BuiltValueField(wireName: r'min_order_value')
  String? get minOrderValue;

  @BuiltValueField(wireName: r'referee_discount')
  RefereeDiscountConfig get refereeDiscount;

  @BuiltValueField(wireName: r'referee_reward')
  RefereeRewardConfig get refereeReward;

  @BuiltValueField(wireName: r'referrer_reward')
  ReferrerRewardConfig get referrerReward;

  ReferralProgramResponse._();

  factory ReferralProgramResponse([void updates(ReferralProgramResponseBuilder b)]) = _$ReferralProgramResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ReferralProgramResponseBuilder b) => b
      ..firstOrderOnly = false;

  @BuiltValueSerializer(custom: true)
  static Serializer<ReferralProgramResponse> get serializer => _$ReferralProgramResponseSerializer();
}

class _$ReferralProgramResponseSerializer implements PrimitiveSerializer<ReferralProgramResponse> {
  @override
  final Iterable<Type> types = const [ReferralProgramResponse, _$ReferralProgramResponse];

  @override
  final String wireName = r'ReferralProgramResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ReferralProgramResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.firstOrderOnly != null) {
      yield r'first_order_only';
      yield serializers.serialize(
        object.firstOrderOnly,
        specifiedType: const FullType(bool),
      );
    }
    if (object.minOrderValue != null) {
      yield r'min_order_value';
      yield serializers.serialize(
        object.minOrderValue,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'referee_discount';
    yield serializers.serialize(
      object.refereeDiscount,
      specifiedType: const FullType(RefereeDiscountConfig),
    );
    yield r'referee_reward';
    yield serializers.serialize(
      object.refereeReward,
      specifiedType: const FullType(RefereeRewardConfig),
    );
    yield r'referrer_reward';
    yield serializers.serialize(
      object.referrerReward,
      specifiedType: const FullType(ReferrerRewardConfig),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ReferralProgramResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ReferralProgramResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'first_order_only':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.firstOrderOnly = valueDes;
          break;
        case r'min_order_value':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.minOrderValue = valueDes;
          break;
        case r'referee_discount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(RefereeDiscountConfig),
          ) as RefereeDiscountConfig;
          result.refereeDiscount.replace(valueDes);
          break;
        case r'referee_reward':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(RefereeRewardConfig),
          ) as RefereeRewardConfig;
          result.refereeReward.replace(valueDes);
          break;
        case r'referrer_reward':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ReferrerRewardConfig),
          ) as ReferrerRewardConfig;
          result.referrerReward.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ReferralProgramResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ReferralProgramResponseBuilder();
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

