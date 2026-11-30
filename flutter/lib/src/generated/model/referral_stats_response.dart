//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/referral_rewards.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'referral_stats_response.g.dart';

/// Current customer's referral stats as a referrer.  Mirrors ``StorefrontStatsOutputSchema`` from the extension-backend.
///
/// Properties:
/// * [currency] 
/// * [pendingReferralsCount] 
/// * [rewards] 
/// * [successfulReferralsCount] 
/// * [totalRevenueAttributed] 
@BuiltValue()
abstract class ReferralStatsResponse implements Built<ReferralStatsResponse, ReferralStatsResponseBuilder> {
  @BuiltValueField(wireName: r'currency')
  String get currency;

  @BuiltValueField(wireName: r'pending_referrals_count')
  int get pendingReferralsCount;

  @BuiltValueField(wireName: r'rewards')
  ReferralRewards get rewards;

  @BuiltValueField(wireName: r'successful_referrals_count')
  int get successfulReferralsCount;

  @BuiltValueField(wireName: r'total_revenue_attributed')
  String get totalRevenueAttributed;

  ReferralStatsResponse._();

  factory ReferralStatsResponse([void updates(ReferralStatsResponseBuilder b)]) = _$ReferralStatsResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ReferralStatsResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ReferralStatsResponse> get serializer => _$ReferralStatsResponseSerializer();
}

class _$ReferralStatsResponseSerializer implements PrimitiveSerializer<ReferralStatsResponse> {
  @override
  final Iterable<Type> types = const [ReferralStatsResponse, _$ReferralStatsResponse];

  @override
  final String wireName = r'ReferralStatsResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ReferralStatsResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'currency';
    yield serializers.serialize(
      object.currency,
      specifiedType: const FullType(String),
    );
    yield r'pending_referrals_count';
    yield serializers.serialize(
      object.pendingReferralsCount,
      specifiedType: const FullType(int),
    );
    yield r'rewards';
    yield serializers.serialize(
      object.rewards,
      specifiedType: const FullType(ReferralRewards),
    );
    yield r'successful_referrals_count';
    yield serializers.serialize(
      object.successfulReferralsCount,
      specifiedType: const FullType(int),
    );
    yield r'total_revenue_attributed';
    yield serializers.serialize(
      object.totalRevenueAttributed,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ReferralStatsResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ReferralStatsResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'currency':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.currency = valueDes;
          break;
        case r'pending_referrals_count':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.pendingReferralsCount = valueDes;
          break;
        case r'rewards':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ReferralRewards),
          ) as ReferralRewards;
          result.rewards.replace(valueDes);
          break;
        case r'successful_referrals_count':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.successfulReferralsCount = valueDes;
          break;
        case r'total_revenue_attributed':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.totalRevenueAttributed = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ReferralStatsResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ReferralStatsResponseBuilder();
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

