//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/referral_order_referrer_reward.dart';
import 'package:zid_mobile_sdks/src/generated/model/referral_order_reward.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'referral_order_response.g.dart';

/// Referee's referral card for one of their orders.  Mirrors ``StorefrontOrderReferralOutputSchema`` from the extension-backend ``customer_referrals`` app.
///
/// Properties:
/// * [refereeReward] 
/// * [referrerReward] 
@BuiltValue()
abstract class ReferralOrderResponse implements Built<ReferralOrderResponse, ReferralOrderResponseBuilder> {
  @BuiltValueField(wireName: r'referee_reward')
  ReferralOrderReward? get refereeReward;

  @BuiltValueField(wireName: r'referrer_reward')
  ReferralOrderReferrerReward? get referrerReward;

  ReferralOrderResponse._();

  factory ReferralOrderResponse([void updates(ReferralOrderResponseBuilder b)]) = _$ReferralOrderResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ReferralOrderResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ReferralOrderResponse> get serializer => _$ReferralOrderResponseSerializer();
}

class _$ReferralOrderResponseSerializer implements PrimitiveSerializer<ReferralOrderResponse> {
  @override
  final Iterable<Type> types = const [ReferralOrderResponse, _$ReferralOrderResponse];

  @override
  final String wireName = r'ReferralOrderResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ReferralOrderResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.refereeReward != null) {
      yield r'referee_reward';
      yield serializers.serialize(
        object.refereeReward,
        specifiedType: const FullType(ReferralOrderReward),
      );
    }
    if (object.referrerReward != null) {
      yield r'referrer_reward';
      yield serializers.serialize(
        object.referrerReward,
        specifiedType: const FullType(ReferralOrderReferrerReward),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ReferralOrderResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ReferralOrderResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'referee_reward':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ReferralOrderReward),
          ) as ReferralOrderReward;
          result.refereeReward.replace(valueDes);
          break;
        case r'referrer_reward':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ReferralOrderReferrerReward),
          ) as ReferralOrderReferrerReward;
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
  ReferralOrderResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ReferralOrderResponseBuilder();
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

