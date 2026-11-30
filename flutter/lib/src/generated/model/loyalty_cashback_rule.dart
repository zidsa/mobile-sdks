//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'loyalty_cashback_rule.g.dart';

/// LoyaltyCashbackRule
///
/// Properties:
/// * [amountToSpend] 
/// * [availableTo] 
/// * [externalId] 
/// * [isActive] 
/// * [pointsRewarded] 
/// * [provider] 
/// * [storeId] 
@BuiltValue()
abstract class LoyaltyCashbackRule implements Built<LoyaltyCashbackRule, LoyaltyCashbackRuleBuilder> {
  @BuiltValueField(wireName: r'amount_to_spend')
  num get amountToSpend;

  @BuiltValueField(wireName: r'available_to')
  JsonObject? get availableTo;

  @BuiltValueField(wireName: r'external_id')
  String get externalId;

  @BuiltValueField(wireName: r'is_active')
  bool get isActive;

  @BuiltValueField(wireName: r'points_rewarded')
  num get pointsRewarded;

  @BuiltValueField(wireName: r'provider')
  String get provider;

  @BuiltValueField(wireName: r'store_id')
  JsonObject? get storeId;

  LoyaltyCashbackRule._();

  factory LoyaltyCashbackRule([void updates(LoyaltyCashbackRuleBuilder b)]) = _$LoyaltyCashbackRule;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(LoyaltyCashbackRuleBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<LoyaltyCashbackRule> get serializer => _$LoyaltyCashbackRuleSerializer();
}

class _$LoyaltyCashbackRuleSerializer implements PrimitiveSerializer<LoyaltyCashbackRule> {
  @override
  final Iterable<Type> types = const [LoyaltyCashbackRule, _$LoyaltyCashbackRule];

  @override
  final String wireName = r'LoyaltyCashbackRule';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    LoyaltyCashbackRule object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'amount_to_spend';
    yield serializers.serialize(
      object.amountToSpend,
      specifiedType: const FullType(num),
    );
    if (object.availableTo != null) {
      yield r'available_to';
      yield serializers.serialize(
        object.availableTo,
        specifiedType: const FullType.nullable(JsonObject),
      );
    }
    yield r'external_id';
    yield serializers.serialize(
      object.externalId,
      specifiedType: const FullType(String),
    );
    yield r'is_active';
    yield serializers.serialize(
      object.isActive,
      specifiedType: const FullType(bool),
    );
    yield r'points_rewarded';
    yield serializers.serialize(
      object.pointsRewarded,
      specifiedType: const FullType(num),
    );
    yield r'provider';
    yield serializers.serialize(
      object.provider,
      specifiedType: const FullType(String),
    );
    if (object.storeId != null) {
      yield r'store_id';
      yield serializers.serialize(
        object.storeId,
        specifiedType: const FullType.nullable(JsonObject),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    LoyaltyCashbackRule object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required LoyaltyCashbackRuleBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'amount_to_spend':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.amountToSpend = valueDes;
          break;
        case r'available_to':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
          result.availableTo = valueDes;
          break;
        case r'external_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.externalId = valueDes;
          break;
        case r'is_active':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isActive = valueDes;
          break;
        case r'points_rewarded':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.pointsRewarded = valueDes;
          break;
        case r'provider':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.provider = valueDes;
          break;
        case r'store_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
          result.storeId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  LoyaltyCashbackRule deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = LoyaltyCashbackRuleBuilder();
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

