//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'referral_order_reward.g.dart';

/// The referee's reward for the order, earned or still to be earned.  Mirrors ``StorefrontOrderRewardSchema`` from the extension-backend. ``amount`` is absolute in ``currency_code``; ``status`` is ``earned`` once credited, ``pending`` while still to be earned.
///
/// Properties:
/// * [amount] 
/// * [currencyCode] 
/// * [expiresAt] 
/// * [points] 
/// * [status] 
/// * [type] 
@BuiltValue()
abstract class ReferralOrderReward implements Built<ReferralOrderReward, ReferralOrderRewardBuilder> {
  @BuiltValueField(wireName: r'amount')
  String get amount;

  @BuiltValueField(wireName: r'currency_code')
  String get currencyCode;

  @BuiltValueField(wireName: r'expires_at')
  DateTime? get expiresAt;

  @BuiltValueField(wireName: r'points')
  int? get points;

  @BuiltValueField(wireName: r'status')
  ReferralOrderRewardStatusEnum get status;
  // enum statusEnum {  earned,  pending,  };

  @BuiltValueField(wireName: r'type')
  String get type;

  ReferralOrderReward._();

  factory ReferralOrderReward([void updates(ReferralOrderRewardBuilder b)]) = _$ReferralOrderReward;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ReferralOrderRewardBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ReferralOrderReward> get serializer => _$ReferralOrderRewardSerializer();
}

class _$ReferralOrderRewardSerializer implements PrimitiveSerializer<ReferralOrderReward> {
  @override
  final Iterable<Type> types = const [ReferralOrderReward, _$ReferralOrderReward];

  @override
  final String wireName = r'ReferralOrderReward';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ReferralOrderReward object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'amount';
    yield serializers.serialize(
      object.amount,
      specifiedType: const FullType(String),
    );
    yield r'currency_code';
    yield serializers.serialize(
      object.currencyCode,
      specifiedType: const FullType(String),
    );
    if (object.expiresAt != null) {
      yield r'expires_at';
      yield serializers.serialize(
        object.expiresAt,
        specifiedType: const FullType.nullable(DateTime),
      );
    }
    if (object.points != null) {
      yield r'points';
      yield serializers.serialize(
        object.points,
        specifiedType: const FullType.nullable(int),
      );
    }
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(ReferralOrderRewardStatusEnum),
    );
    yield r'type';
    yield serializers.serialize(
      object.type,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ReferralOrderReward object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ReferralOrderRewardBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'amount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.amount = valueDes;
          break;
        case r'currency_code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.currencyCode = valueDes;
          break;
        case r'expires_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.expiresAt = valueDes;
          break;
        case r'points':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.points = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ReferralOrderRewardStatusEnum),
          ) as ReferralOrderRewardStatusEnum;
          result.status = valueDes;
          break;
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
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
  ReferralOrderReward deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ReferralOrderRewardBuilder();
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

class ReferralOrderRewardStatusEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'earned')
  static const ReferralOrderRewardStatusEnum earned = _$referralOrderRewardStatusEnum_earned;
  @BuiltValueEnumConst(wireName: r'pending')
  static const ReferralOrderRewardStatusEnum pending = _$referralOrderRewardStatusEnum_pending;

  static Serializer<ReferralOrderRewardStatusEnum> get serializer => _$referralOrderRewardStatusEnumSerializer;

  const ReferralOrderRewardStatusEnum._(String name): super(name);

  static BuiltSet<ReferralOrderRewardStatusEnum> get values => _$referralOrderRewardStatusEnumValues;
  static ReferralOrderRewardStatusEnum valueOf(String name) => _$referralOrderRewardStatusEnumValueOf(name);
}

