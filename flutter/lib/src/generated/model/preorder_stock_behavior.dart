//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'preorder_stock_behavior.g.dart';

class PreorderStockBehavior extends EnumClass {

  @BuiltValueEnumConst(wireName: r'IN_STOCK_ONLY')
  static const PreorderStockBehavior IN_STOCK_ONLY = _$IN_STOCK_ONLY;
  @BuiltValueEnumConst(wireName: r'OUT_OF_STOCK_ONLY')
  static const PreorderStockBehavior OUT_OF_STOCK_ONLY = _$OUT_OF_STOCK_ONLY;

  static Serializer<PreorderStockBehavior> get serializer => _$preorderStockBehaviorSerializer;

  const PreorderStockBehavior._(String name): super(name);

  static BuiltSet<PreorderStockBehavior> get values => _$values;
  static PreorderStockBehavior valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class PreorderStockBehaviorMixin = Object with _$PreorderStockBehaviorMixin;

