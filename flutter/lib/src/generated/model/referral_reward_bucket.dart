//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'referral_reward_bucket.g.dart';

/// A single reward bucket split by reward channel.  ``loyalty_points`` and ``wallet_cashback`` are monetary amounts in the stats currency; ``points`` is the whole loyalty points count (0 for non-loyalty rewards).
///
/// Properties:
/// * [loyaltyPoints] 
/// * [points] 
/// * [walletCashback] 
@BuiltValue()
abstract class ReferralRewardBucket implements Built<ReferralRewardBucket, ReferralRewardBucketBuilder> {
  @BuiltValueField(wireName: r'loyalty_points')
  String? get loyaltyPoints;

  @BuiltValueField(wireName: r'points')
  int? get points;

  @BuiltValueField(wireName: r'wallet_cashback')
  String? get walletCashback;

  ReferralRewardBucket._();

  factory ReferralRewardBucket([void updates(ReferralRewardBucketBuilder b)]) = _$ReferralRewardBucket;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ReferralRewardBucketBuilder b) => b
      ..loyaltyPoints = '0'
      ..points = 0
      ..walletCashback = '0';

  @BuiltValueSerializer(custom: true)
  static Serializer<ReferralRewardBucket> get serializer => _$ReferralRewardBucketSerializer();
}

class _$ReferralRewardBucketSerializer implements PrimitiveSerializer<ReferralRewardBucket> {
  @override
  final Iterable<Type> types = const [ReferralRewardBucket, _$ReferralRewardBucket];

  @override
  final String wireName = r'ReferralRewardBucket';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ReferralRewardBucket object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.loyaltyPoints != null) {
      yield r'loyalty_points';
      yield serializers.serialize(
        object.loyaltyPoints,
        specifiedType: const FullType(String),
      );
    }
    if (object.points != null) {
      yield r'points';
      yield serializers.serialize(
        object.points,
        specifiedType: const FullType(int),
      );
    }
    if (object.walletCashback != null) {
      yield r'wallet_cashback';
      yield serializers.serialize(
        object.walletCashback,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ReferralRewardBucket object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ReferralRewardBucketBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'loyalty_points':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.loyaltyPoints = valueDes;
          break;
        case r'points':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.points = valueDes;
          break;
        case r'wallet_cashback':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.walletCashback = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ReferralRewardBucket deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ReferralRewardBucketBuilder();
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

