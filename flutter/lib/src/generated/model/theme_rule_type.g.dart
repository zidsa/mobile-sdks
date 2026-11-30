// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'theme_rule_type.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ThemeRuleType _$urlPath = const ThemeRuleType._('urlPath');
const ThemeRuleType _$header = const ThemeRuleType._('header');
const ThemeRuleType _$marketId = const ThemeRuleType._('marketId');

ThemeRuleType _$valueOf(String name) {
  switch (name) {
    case 'urlPath':
      return _$urlPath;
    case 'header':
      return _$header;
    case 'marketId':
      return _$marketId;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ThemeRuleType> _$values = BuiltSet<ThemeRuleType>(
  const <ThemeRuleType>[_$urlPath, _$header, _$marketId],
);

class _$ThemeRuleTypeMeta {
  const _$ThemeRuleTypeMeta();
  ThemeRuleType get urlPath => _$urlPath;
  ThemeRuleType get header => _$header;
  ThemeRuleType get marketId => _$marketId;
  ThemeRuleType valueOf(String name) => _$valueOf(name);
  BuiltSet<ThemeRuleType> get values => _$values;
}

mixin _$ThemeRuleTypeMixin {
  // ignore: non_constant_identifier_names
  _$ThemeRuleTypeMeta get ThemeRuleType => const _$ThemeRuleTypeMeta();
}

Serializer<ThemeRuleType> _$themeRuleTypeSerializer =
    _$ThemeRuleTypeSerializer();

class _$ThemeRuleTypeSerializer implements PrimitiveSerializer<ThemeRuleType> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'urlPath': 'url_path',
    'header': 'header',
    'marketId': 'market_id',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'url_path': 'urlPath',
    'header': 'header',
    'market_id': 'marketId',
  };

  @override
  final Iterable<Type> types = const <Type>[ThemeRuleType];
  @override
  final String wireName = 'ThemeRuleType';

  @override
  Object serialize(
    Serializers serializers,
    ThemeRuleType object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  ThemeRuleType deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => ThemeRuleType.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
