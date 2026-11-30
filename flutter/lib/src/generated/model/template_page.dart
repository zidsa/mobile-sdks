//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'template_page.g.dart';

class TemplatePage extends EnumClass {

  @BuiltValueEnumConst(wireName: r'home')
  static const TemplatePage home = _$home;

  static Serializer<TemplatePage> get serializer => _$templatePageSerializer;

  const TemplatePage._(String name): super(name);

  static BuiltSet<TemplatePage> get values => _$values;
  static TemplatePage valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class TemplatePageMixin = Object with _$TemplatePageMixin;

