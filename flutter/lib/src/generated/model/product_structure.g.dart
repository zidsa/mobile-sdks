// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_structure.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ProductStructure _$standalone = const ProductStructure._('standalone');
const ProductStructure _$parent = const ProductStructure._('parent');
const ProductStructure _$child = const ProductStructure._('child');

ProductStructure _$valueOf(String name) {
  switch (name) {
    case 'standalone':
      return _$standalone;
    case 'parent':
      return _$parent;
    case 'child':
      return _$child;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ProductStructure> _$values = BuiltSet<ProductStructure>(
  const <ProductStructure>[_$standalone, _$parent, _$child],
);

class _$ProductStructureMeta {
  const _$ProductStructureMeta();
  ProductStructure get standalone => _$standalone;
  ProductStructure get parent => _$parent;
  ProductStructure get child => _$child;
  ProductStructure valueOf(String name) => _$valueOf(name);
  BuiltSet<ProductStructure> get values => _$values;
}

mixin _$ProductStructureMixin {
  // ignore: non_constant_identifier_names
  _$ProductStructureMeta get ProductStructure => const _$ProductStructureMeta();
}

Serializer<ProductStructure> _$productStructureSerializer =
    _$ProductStructureSerializer();

class _$ProductStructureSerializer
    implements PrimitiveSerializer<ProductStructure> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'standalone': 'standalone',
    'parent': 'parent',
    'child': 'child',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'standalone': 'standalone',
    'parent': 'parent',
    'child': 'child',
  };

  @override
  final Iterable<Type> types = const <Type>[ProductStructure];
  @override
  final String wireName = 'ProductStructure';

  @override
  Object serialize(
    Serializers serializers,
    ProductStructure object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  ProductStructure deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => ProductStructure.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
