//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/theme.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'theme_rule.g.dart';

/// ThemeRule
///
/// Properties:
/// * [countries] 
/// * [id] 
/// * [priority] 
/// * [ruleConfig] 
/// * [ruleType] 
/// * [theme] 
@BuiltValue()
abstract class ThemeRule implements Built<ThemeRule, ThemeRuleBuilder> {
  @BuiltValueField(wireName: r'countries')
  BuiltList<String>? get countries;

  @BuiltValueField(wireName: r'id')
  String? get id;

  @BuiltValueField(wireName: r'priority')
  int? get priority;

  @BuiltValueField(wireName: r'rule_config')
  BuiltMap<String, JsonObject?>? get ruleConfig;

  @BuiltValueField(wireName: r'rule_type')
  JsonObject? get ruleType;

  @BuiltValueField(wireName: r'theme')
  Theme get theme;

  ThemeRule._();

  factory ThemeRule([void updates(ThemeRuleBuilder b)]) = _$ThemeRule;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ThemeRuleBuilder b) => b
      ..priority = 0;

  @BuiltValueSerializer(custom: true)
  static Serializer<ThemeRule> get serializer => _$ThemeRuleSerializer();
}

class _$ThemeRuleSerializer implements PrimitiveSerializer<ThemeRule> {
  @override
  final Iterable<Type> types = const [ThemeRule, _$ThemeRule];

  @override
  final String wireName = r'ThemeRule';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ThemeRule object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.countries != null) {
      yield r'countries';
      yield serializers.serialize(
        object.countries,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.priority != null) {
      yield r'priority';
      yield serializers.serialize(
        object.priority,
        specifiedType: const FullType(int),
      );
    }
    if (object.ruleConfig != null) {
      yield r'rule_config';
      yield serializers.serialize(
        object.ruleConfig,
        specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
      );
    }
    yield r'rule_type';
    yield object.ruleType == null ? null : serializers.serialize(
      object.ruleType,
      specifiedType: const FullType.nullable(JsonObject),
    );
    yield r'theme';
    yield serializers.serialize(
      object.theme,
      specifiedType: const FullType(Theme),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ThemeRule object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ThemeRuleBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'countries':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.countries.replace(valueDes);
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.id = valueDes;
          break;
        case r'priority':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.priority = valueDes;
          break;
        case r'rule_config':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>;
          result.ruleConfig.replace(valueDes);
          break;
        case r'rule_type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
          result.ruleType = valueDes;
          break;
        case r'theme':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Theme),
          ) as Theme;
          result.theme.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ThemeRule deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ThemeRuleBuilder();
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

