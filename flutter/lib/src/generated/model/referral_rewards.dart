//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/referral_reward_bucket.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'referral_rewards.g.dart';

/// Reward totals split into issued / pending buckets.  ``pending`` includes projections for referral orders not yet released (still within the cooling period / awaiting completion).
///
/// Properties:
/// * [issued] 
/// * [pending] 
@BuiltValue()
abstract class ReferralRewards implements Built<ReferralRewards, ReferralRewardsBuilder> {
  @BuiltValueField(wireName: r'issued')
  ReferralRewardBucket get issued;

  @BuiltValueField(wireName: r'pending')
  ReferralRewardBucket get pending;

  ReferralRewards._();

  factory ReferralRewards([void updates(ReferralRewardsBuilder b)]) = _$ReferralRewards;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ReferralRewardsBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ReferralRewards> get serializer => _$ReferralRewardsSerializer();
}

class _$ReferralRewardsSerializer implements PrimitiveSerializer<ReferralRewards> {
  @override
  final Iterable<Type> types = const [ReferralRewards, _$ReferralRewards];

  @override
  final String wireName = r'ReferralRewards';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ReferralRewards object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'issued';
    yield serializers.serialize(
      object.issued,
      specifiedType: const FullType(ReferralRewardBucket),
    );
    yield r'pending';
    yield serializers.serialize(
      object.pending,
      specifiedType: const FullType(ReferralRewardBucket),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ReferralRewards object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ReferralRewardsBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'issued':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ReferralRewardBucket),
          ) as ReferralRewardBucket;
          result.issued.replace(valueDes);
          break;
        case r'pending':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ReferralRewardBucket),
          ) as ReferralRewardBucket;
          result.pending.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ReferralRewards deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ReferralRewardsBuilder();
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

