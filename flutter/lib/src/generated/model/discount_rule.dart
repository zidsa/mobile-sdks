//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:zid_mobile_sdks/src/generated/model/discount_action.dart';
import 'package:zid_mobile_sdks/src/generated/model/discount_condition.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'discount_rule.g.dart';

/// DiscountRule
///
/// Properties:
/// * [actions] 
/// * [autoAdding] 
/// * [channel] 
/// * [channelName] 
/// * [code] 
/// * [conditions] 
/// * [conditionsCriteria] 
/// * [description] 
/// * [enabled] 
/// * [endDate] 
/// * [id] 
/// * [meta] 
/// * [name] 
/// * [startDate] 
/// * [statusCode] 
/// * [usesCustomer] 
/// * [usesTotal] 
@BuiltValue()
abstract class DiscountRule implements Built<DiscountRule, DiscountRuleBuilder> {
  @BuiltValueField(wireName: r'actions')
  BuiltList<DiscountAction> get actions;

  @BuiltValueField(wireName: r'auto_adding')
  bool? get autoAdding;

  @BuiltValueField(wireName: r'channel')
  String? get channel;

  @BuiltValueField(wireName: r'channel_name')
  BuiltMap<String, JsonObject?>? get channelName;

  @BuiltValueField(wireName: r'code')
  String get code;

  @BuiltValueField(wireName: r'conditions')
  BuiltList<DiscountCondition> get conditions;

  @BuiltValueField(wireName: r'conditions_criteria')
  DiscountRuleConditionsCriteriaEnum get conditionsCriteria;
  // enum conditionsCriteriaEnum {  all,  any,  none,  };

  @BuiltValueField(wireName: r'description')
  String get description;

  @BuiltValueField(wireName: r'enabled')
  bool get enabled;

  @BuiltValueField(wireName: r'end_date')
  DateTime? get endDate;

  @BuiltValueField(wireName: r'id')
  JsonObject? get id;

  @BuiltValueField(wireName: r'meta')
  BuiltMap<String, JsonObject?>? get meta;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'start_date')
  DateTime? get startDate;

  @BuiltValueField(wireName: r'status_code')
  String get statusCode;

  @BuiltValueField(wireName: r'uses_customer')
  int? get usesCustomer;

  @BuiltValueField(wireName: r'uses_total')
  int? get usesTotal;

  DiscountRule._();

  factory DiscountRule([void updates(DiscountRuleBuilder b)]) = _$DiscountRule;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DiscountRuleBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<DiscountRule> get serializer => _$DiscountRuleSerializer();
}

class _$DiscountRuleSerializer implements PrimitiveSerializer<DiscountRule> {
  @override
  final Iterable<Type> types = const [DiscountRule, _$DiscountRule];

  @override
  final String wireName = r'DiscountRule';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DiscountRule object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'actions';
    yield serializers.serialize(
      object.actions,
      specifiedType: const FullType(BuiltList, [FullType(DiscountAction)]),
    );
    if (object.autoAdding != null) {
      yield r'auto_adding';
      yield serializers.serialize(
        object.autoAdding,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.channel != null) {
      yield r'channel';
      yield serializers.serialize(
        object.channel,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.channelName != null) {
      yield r'channel_name';
      yield serializers.serialize(
        object.channelName,
        specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
      );
    }
    yield r'code';
    yield serializers.serialize(
      object.code,
      specifiedType: const FullType(String),
    );
    yield r'conditions';
    yield serializers.serialize(
      object.conditions,
      specifiedType: const FullType(BuiltList, [FullType(DiscountCondition)]),
    );
    yield r'conditions_criteria';
    yield serializers.serialize(
      object.conditionsCriteria,
      specifiedType: const FullType(DiscountRuleConditionsCriteriaEnum),
    );
    yield r'description';
    yield serializers.serialize(
      object.description,
      specifiedType: const FullType(String),
    );
    yield r'enabled';
    yield serializers.serialize(
      object.enabled,
      specifiedType: const FullType(bool),
    );
    if (object.endDate != null) {
      yield r'end_date';
      yield serializers.serialize(
        object.endDate,
        specifiedType: const FullType.nullable(DateTime),
      );
    }
    yield r'id';
    yield object.id == null ? null : serializers.serialize(
      object.id,
      specifiedType: const FullType.nullable(JsonObject),
    );
    if (object.meta != null) {
      yield r'meta';
      yield serializers.serialize(
        object.meta,
        specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
      );
    }
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    if (object.startDate != null) {
      yield r'start_date';
      yield serializers.serialize(
        object.startDate,
        specifiedType: const FullType.nullable(DateTime),
      );
    }
    yield r'status_code';
    yield serializers.serialize(
      object.statusCode,
      specifiedType: const FullType(String),
    );
    if (object.usesCustomer != null) {
      yield r'uses_customer';
      yield serializers.serialize(
        object.usesCustomer,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.usesTotal != null) {
      yield r'uses_total';
      yield serializers.serialize(
        object.usesTotal,
        specifiedType: const FullType.nullable(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    DiscountRule object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required DiscountRuleBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'actions':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(DiscountAction)]),
          ) as BuiltList<DiscountAction>;
          result.actions.replace(valueDes);
          break;
        case r'auto_adding':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.autoAdding = valueDes;
          break;
        case r'channel':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.channel = valueDes;
          break;
        case r'channel_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>?;
          if (valueDes == null) continue;
          result.channelName.replace(valueDes);
          break;
        case r'code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.code = valueDes;
          break;
        case r'conditions':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(DiscountCondition)]),
          ) as BuiltList<DiscountCondition>;
          result.conditions.replace(valueDes);
          break;
        case r'conditions_criteria':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DiscountRuleConditionsCriteriaEnum),
          ) as DiscountRuleConditionsCriteriaEnum;
          result.conditionsCriteria = valueDes;
          break;
        case r'description':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.description = valueDes;
          break;
        case r'enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.enabled = valueDes;
          break;
        case r'end_date':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.endDate = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
          result.id = valueDes;
          break;
        case r'meta':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>?;
          if (valueDes == null) continue;
          result.meta.replace(valueDes);
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'start_date':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.startDate = valueDes;
          break;
        case r'status_code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.statusCode = valueDes;
          break;
        case r'uses_customer':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.usesCustomer = valueDes;
          break;
        case r'uses_total':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.usesTotal = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  DiscountRule deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DiscountRuleBuilder();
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

class DiscountRuleConditionsCriteriaEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'all')
  static const DiscountRuleConditionsCriteriaEnum all = _$discountRuleConditionsCriteriaEnum_all;
  @BuiltValueEnumConst(wireName: r'any')
  static const DiscountRuleConditionsCriteriaEnum any = _$discountRuleConditionsCriteriaEnum_any;
  @BuiltValueEnumConst(wireName: r'none')
  static const DiscountRuleConditionsCriteriaEnum none = _$discountRuleConditionsCriteriaEnum_none;

  static Serializer<DiscountRuleConditionsCriteriaEnum> get serializer => _$discountRuleConditionsCriteriaEnumSerializer;

  const DiscountRuleConditionsCriteriaEnum._(String name): super(name);

  static BuiltSet<DiscountRuleConditionsCriteriaEnum> get values => _$discountRuleConditionsCriteriaEnumValues;
  static DiscountRuleConditionsCriteriaEnum valueOf(String name) => _$discountRuleConditionsCriteriaEnumValueOf(name);
}

