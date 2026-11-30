//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'product_structure.g.dart';

class ProductStructure extends EnumClass {

  @BuiltValueEnumConst(wireName: r'standalone')
  static const ProductStructure standalone = _$standalone;
  @BuiltValueEnumConst(wireName: r'parent')
  static const ProductStructure parent = _$parent;
  @BuiltValueEnumConst(wireName: r'child')
  static const ProductStructure child = _$child;

  static Serializer<ProductStructure> get serializer => _$productStructureSerializer;

  const ProductStructure._(String name): super(name);

  static BuiltSet<ProductStructure> get values => _$values;
  static ProductStructure valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class ProductStructureMixin = Object with _$ProductStructureMixin;

