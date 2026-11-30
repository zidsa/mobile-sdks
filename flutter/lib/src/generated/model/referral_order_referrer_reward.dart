//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'referral_order_referrer_reward.g.dart';

/// Referrer reward for the invite CTA.  Mirrors ``StorefrontOrderReferrerRewardSchema`` from the extension-backend. ``display_value`` is ready to render; None means generic points copy.
///
/// Properties:
/// * [displayValue] 
/// * [enabled] 
/// * [type] 
@BuiltValue()
abstract class ReferralOrderReferrerReward implements Built<ReferralOrderReferrerReward, ReferralOrderReferrerRewardBuilder> {
  @BuiltValueField(wireName: r'display_value')
  String? get displayValue;

  @BuiltValueField(wireName: r'enabled')
  bool get enabled;

  @BuiltValueField(wireName: r'type')
  String? get type;

  ReferralOrderReferrerReward._();

  factory ReferralOrderReferrerReward([void updates(ReferralOrderReferrerRewardBuilder b)]) = _$ReferralOrderReferrerReward;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ReferralOrderReferrerRewardBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ReferralOrderReferrerReward> get serializer => _$ReferralOrderReferrerRewardSerializer();
}

class _$ReferralOrderReferrerRewardSerializer implements PrimitiveSerializer<ReferralOrderReferrerReward> {
  @override
  final Iterable<Type> types = const [ReferralOrderReferrerReward, _$ReferralOrderReferrerReward];

  @override
  final String wireName = r'ReferralOrderReferrerReward';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ReferralOrderReferrerReward object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.displayValue != null) {
      yield r'display_value';
      yield serializers.serialize(
        object.displayValue,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'enabled';
    yield serializers.serialize(
      object.enabled,
      specifiedType: const FullType(bool),
    );
    if (object.type != null) {
      yield r'type';
      yield serializers.serialize(
        object.type,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ReferralOrderReferrerReward object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ReferralOrderReferrerRewardBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'display_value':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.displayValue = valueDes;
          break;
        case r'enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.enabled = valueDes;
          break;
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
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
  ReferralOrderReferrerReward deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ReferralOrderReferrerRewardBuilder();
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

