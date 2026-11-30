//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'referral_identity_response.g.dart';

/// Current customer's referral identity.  Mirrors ``ReferrerOutputSchema`` from the extension-backend ``customer_referrals`` app. ``currency_code`` is the frozen currency of the money totals; loyalty rewards are counted at their store-currency value in ``total_loyalty_rewards_issued``.
///
/// Properties:
/// * [code] 
/// * [createdAt] 
/// * [currencyCode] 
/// * [customerId] 
/// * [id] 
/// * [linkPath] 
/// * [linkUrl] 
/// * [successfulReferralsCount] 
/// * [totalCashbackRewardsIssued] 
/// * [totalLoyaltyRewardsIssued] 
/// * [totalRevenueAttributed] 
/// * [totalRewardsIssued] 
@BuiltValue()
abstract class ReferralIdentityResponse implements Built<ReferralIdentityResponse, ReferralIdentityResponseBuilder> {
  @BuiltValueField(wireName: r'code')
  String get code;

  @BuiltValueField(wireName: r'created_at')
  DateTime get createdAt;

  @BuiltValueField(wireName: r'currency_code')
  String? get currencyCode;

  @BuiltValueField(wireName: r'customer_id')
  int get customerId;

  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'link_path')
  String get linkPath;

  @BuiltValueField(wireName: r'link_url')
  String? get linkUrl;

  @BuiltValueField(wireName: r'successful_referrals_count')
  int get successfulReferralsCount;

  @BuiltValueField(wireName: r'total_cashback_rewards_issued')
  String? get totalCashbackRewardsIssued;

  @BuiltValueField(wireName: r'total_loyalty_rewards_issued')
  String? get totalLoyaltyRewardsIssued;

  @BuiltValueField(wireName: r'total_revenue_attributed')
  String get totalRevenueAttributed;

  @BuiltValueField(wireName: r'total_rewards_issued')
  String get totalRewardsIssued;

  ReferralIdentityResponse._();

  factory ReferralIdentityResponse([void updates(ReferralIdentityResponseBuilder b)]) = _$ReferralIdentityResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ReferralIdentityResponseBuilder b) => b
      ..currencyCode = ''
      ..totalCashbackRewardsIssued = '0'
      ..totalLoyaltyRewardsIssued = '0';

  @BuiltValueSerializer(custom: true)
  static Serializer<ReferralIdentityResponse> get serializer => _$ReferralIdentityResponseSerializer();
}

class _$ReferralIdentityResponseSerializer implements PrimitiveSerializer<ReferralIdentityResponse> {
  @override
  final Iterable<Type> types = const [ReferralIdentityResponse, _$ReferralIdentityResponse];

  @override
  final String wireName = r'ReferralIdentityResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ReferralIdentityResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'code';
    yield serializers.serialize(
      object.code,
      specifiedType: const FullType(String),
    );
    yield r'created_at';
    yield serializers.serialize(
      object.createdAt,
      specifiedType: const FullType(DateTime),
    );
    if (object.currencyCode != null) {
      yield r'currency_code';
      yield serializers.serialize(
        object.currencyCode,
        specifiedType: const FullType(String),
      );
    }
    yield r'customer_id';
    yield serializers.serialize(
      object.customerId,
      specifiedType: const FullType(int),
    );
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'link_path';
    yield serializers.serialize(
      object.linkPath,
      specifiedType: const FullType(String),
    );
    if (object.linkUrl != null) {
      yield r'link_url';
      yield serializers.serialize(
        object.linkUrl,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'successful_referrals_count';
    yield serializers.serialize(
      object.successfulReferralsCount,
      specifiedType: const FullType(int),
    );
    if (object.totalCashbackRewardsIssued != null) {
      yield r'total_cashback_rewards_issued';
      yield serializers.serialize(
        object.totalCashbackRewardsIssued,
        specifiedType: const FullType(String),
      );
    }
    if (object.totalLoyaltyRewardsIssued != null) {
      yield r'total_loyalty_rewards_issued';
      yield serializers.serialize(
        object.totalLoyaltyRewardsIssued,
        specifiedType: const FullType(String),
      );
    }
    yield r'total_revenue_attributed';
    yield serializers.serialize(
      object.totalRevenueAttributed,
      specifiedType: const FullType(String),
    );
    yield r'total_rewards_issued';
    yield serializers.serialize(
      object.totalRewardsIssued,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ReferralIdentityResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ReferralIdentityResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.code = valueDes;
          break;
        case r'created_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.createdAt = valueDes;
          break;
        case r'currency_code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.currencyCode = valueDes;
          break;
        case r'customer_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.customerId = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'link_path':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.linkPath = valueDes;
          break;
        case r'link_url':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.linkUrl = valueDes;
          break;
        case r'successful_referrals_count':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.successfulReferralsCount = valueDes;
          break;
        case r'total_cashback_rewards_issued':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.totalCashbackRewardsIssued = valueDes;
          break;
        case r'total_loyalty_rewards_issued':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.totalLoyaltyRewardsIssued = valueDes;
          break;
        case r'total_revenue_attributed':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.totalRevenueAttributed = valueDes;
          break;
        case r'total_rewards_issued':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.totalRewardsIssued = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ReferralIdentityResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ReferralIdentityResponseBuilder();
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

