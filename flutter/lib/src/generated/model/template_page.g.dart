// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'template_page.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const TemplatePage _$home = const TemplatePage._('home');

TemplatePage _$valueOf(String name) {
  switch (name) {
    case 'home':
      return _$home;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<TemplatePage> _$values = BuiltSet<TemplatePage>(
  const <TemplatePage>[_$home],
);

class _$TemplatePageMeta {
  const _$TemplatePageMeta();
  TemplatePage get home => _$home;
  TemplatePage valueOf(String name) => _$valueOf(name);
  BuiltSet<TemplatePage> get values => _$values;
}

mixin _$TemplatePageMixin {
  // ignore: non_constant_identifier_names
  _$TemplatePageMeta get TemplatePage => const _$TemplatePageMeta();
}

Serializer<TemplatePage> _$templatePageSerializer = _$TemplatePageSerializer();

class _$TemplatePageSerializer implements PrimitiveSerializer<TemplatePage> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'home': 'home',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'home': 'home',
  };

  @override
  final Iterable<Type> types = const <Type>[TemplatePage];
  @override
  final String wireName = 'TemplatePage';

  @override
  Object serialize(
    Serializers serializers,
    TemplatePage object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  TemplatePage deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => TemplatePage.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
