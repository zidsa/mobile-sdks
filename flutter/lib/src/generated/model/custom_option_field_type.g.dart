// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'custom_option_field_type.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const CustomOptionFieldType _$CHECKBOX = const CustomOptionFieldType._(
  'CHECKBOX',
);
const CustomOptionFieldType _$DROPDOWN = const CustomOptionFieldType._(
  'DROPDOWN',
);

CustomOptionFieldType _$valueOf(String name) {
  switch (name) {
    case 'CHECKBOX':
      return _$CHECKBOX;
    case 'DROPDOWN':
      return _$DROPDOWN;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<CustomOptionFieldType> _$values =
    BuiltSet<CustomOptionFieldType>(const <CustomOptionFieldType>[
      _$CHECKBOX,
      _$DROPDOWN,
    ]);

class _$CustomOptionFieldTypeMeta {
  const _$CustomOptionFieldTypeMeta();
  CustomOptionFieldType get CHECKBOX => _$CHECKBOX;
  CustomOptionFieldType get DROPDOWN => _$DROPDOWN;
  CustomOptionFieldType valueOf(String name) => _$valueOf(name);
  BuiltSet<CustomOptionFieldType> get values => _$values;
}

mixin _$CustomOptionFieldTypeMixin {
  // ignore: non_constant_identifier_names
  _$CustomOptionFieldTypeMeta get CustomOptionFieldType =>
      const _$CustomOptionFieldTypeMeta();
}

Serializer<CustomOptionFieldType> _$customOptionFieldTypeSerializer =
    _$CustomOptionFieldTypeSerializer();

class _$CustomOptionFieldTypeSerializer
    implements PrimitiveSerializer<CustomOptionFieldType> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'CHECKBOX': 'CHECKBOX',
    'DROPDOWN': 'DROPDOWN',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'CHECKBOX': 'CHECKBOX',
    'DROPDOWN': 'DROPDOWN',
  };

  @override
  final Iterable<Type> types = const <Type>[CustomOptionFieldType];
  @override
  final String wireName = 'CustomOptionFieldType';

  @override
  Object serialize(
    Serializers serializers,
    CustomOptionFieldType object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  CustomOptionFieldType deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => CustomOptionFieldType.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
