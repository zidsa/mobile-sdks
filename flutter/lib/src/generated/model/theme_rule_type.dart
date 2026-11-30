//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'theme_rule_type.g.dart';

class ThemeRuleType extends EnumClass {

  @BuiltValueEnumConst(wireName: r'url_path')
  static const ThemeRuleType urlPath = _$urlPath;
  @BuiltValueEnumConst(wireName: r'header')
  static const ThemeRuleType header = _$header;
  @BuiltValueEnumConst(wireName: r'market_id')
  static const ThemeRuleType marketId = _$marketId;

  static Serializer<ThemeRuleType> get serializer => _$themeRuleTypeSerializer;

  const ThemeRuleType._(String name): super(name);

  static BuiltSet<ThemeRuleType> get values => _$values;
  static ThemeRuleType valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class ThemeRuleTypeMixin = Object with _$ThemeRuleTypeMixin;

