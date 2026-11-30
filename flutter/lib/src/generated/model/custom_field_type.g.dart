// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'custom_field_type.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const CustomFieldType _$TEXT = const CustomFieldType._('TEXT');
const CustomFieldType _$NUMBER = const CustomFieldType._('NUMBER');
const CustomFieldType _$URL = const CustomFieldType._('URL');
const CustomFieldType _$FILE = const CustomFieldType._('FILE');
const CustomFieldType _$IMAGE = const CustomFieldType._('IMAGE');
const CustomFieldType _$DATE = const CustomFieldType._('DATE');
const CustomFieldType _$TIME = const CustomFieldType._('TIME');

CustomFieldType _$valueOf(String name) {
  switch (name) {
    case 'TEXT':
      return _$TEXT;
    case 'NUMBER':
      return _$NUMBER;
    case 'URL':
      return _$URL;
    case 'FILE':
      return _$FILE;
    case 'IMAGE':
      return _$IMAGE;
    case 'DATE':
      return _$DATE;
    case 'TIME':
      return _$TIME;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<CustomFieldType> _$values = BuiltSet<CustomFieldType>(
  const <CustomFieldType>[
    _$TEXT,
    _$NUMBER,
    _$URL,
    _$FILE,
    _$IMAGE,
    _$DATE,
    _$TIME,
  ],
);

class _$CustomFieldTypeMeta {
  const _$CustomFieldTypeMeta();
  CustomFieldType get TEXT => _$TEXT;
  CustomFieldType get NUMBER => _$NUMBER;
  CustomFieldType get URL => _$URL;
  CustomFieldType get FILE => _$FILE;
  CustomFieldType get IMAGE => _$IMAGE;
  CustomFieldType get DATE => _$DATE;
  CustomFieldType get TIME => _$TIME;
  CustomFieldType valueOf(String name) => _$valueOf(name);
  BuiltSet<CustomFieldType> get values => _$values;
}

mixin _$CustomFieldTypeMixin {
  // ignore: non_constant_identifier_names
  _$CustomFieldTypeMeta get CustomFieldType => const _$CustomFieldTypeMeta();
}

Serializer<CustomFieldType> _$customFieldTypeSerializer =
    _$CustomFieldTypeSerializer();

class _$CustomFieldTypeSerializer
    implements PrimitiveSerializer<CustomFieldType> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'TEXT': 'TEXT',
    'NUMBER': 'NUMBER',
    'URL': 'URL',
    'FILE': 'FILE',
    'IMAGE': 'IMAGE',
    'DATE': 'DATE',
    'TIME': 'TIME',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'TEXT': 'TEXT',
    'NUMBER': 'NUMBER',
    'URL': 'URL',
    'FILE': 'FILE',
    'IMAGE': 'IMAGE',
    'DATE': 'DATE',
    'TIME': 'TIME',
  };

  @override
  final Iterable<Type> types = const <Type>[CustomFieldType];
  @override
  final String wireName = 'CustomFieldType';

  @override
  Object serialize(
    Serializers serializers,
    CustomFieldType object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  CustomFieldType deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => CustomFieldType.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
