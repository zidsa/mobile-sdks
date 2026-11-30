//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'product_class_enum.g.dart';

class ProductClassEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'crowdfunding_project')
  static const ProductClassEnum crowdfundingProject = _$crowdfundingProject;
  @BuiltValueEnumConst(wireName: r'donation_item')
  static const ProductClassEnum donationItem = _$donationItem;
  @BuiltValueEnumConst(wireName: r'voucher')
  static const ProductClassEnum voucher = _$voucher;
  @BuiltValueEnumConst(wireName: r'downloadable')
  static const ProductClassEnum downloadable = _$downloadable;
  @BuiltValueEnumConst(wireName: r'grouped_product')
  static const ProductClassEnum groupedProduct = _$groupedProduct;
  @BuiltValueEnumConst(wireName: r'dynamic_bundle')
  static const ProductClassEnum dynamicBundle = _$dynamicBundle;

  static Serializer<ProductClassEnum> get serializer => _$productClassEnumSerializer;

  const ProductClassEnum._(String name): super(name);

  static BuiltSet<ProductClassEnum> get values => _$values;
  static ProductClassEnum valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class ProductClassEnumMixin = Object with _$ProductClassEnumMixin;

