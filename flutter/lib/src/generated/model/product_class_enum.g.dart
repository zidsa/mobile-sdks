// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_class_enum.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ProductClassEnum _$crowdfundingProject = const ProductClassEnum._(
  'crowdfundingProject',
);
const ProductClassEnum _$donationItem = const ProductClassEnum._(
  'donationItem',
);
const ProductClassEnum _$voucher = const ProductClassEnum._('voucher');
const ProductClassEnum _$downloadable = const ProductClassEnum._(
  'downloadable',
);
const ProductClassEnum _$groupedProduct = const ProductClassEnum._(
  'groupedProduct',
);
const ProductClassEnum _$dynamicBundle = const ProductClassEnum._(
  'dynamicBundle',
);

ProductClassEnum _$valueOf(String name) {
  switch (name) {
    case 'crowdfundingProject':
      return _$crowdfundingProject;
    case 'donationItem':
      return _$donationItem;
    case 'voucher':
      return _$voucher;
    case 'downloadable':
      return _$downloadable;
    case 'groupedProduct':
      return _$groupedProduct;
    case 'dynamicBundle':
      return _$dynamicBundle;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ProductClassEnum> _$values =
    BuiltSet<ProductClassEnum>(const <ProductClassEnum>[
      _$crowdfundingProject,
      _$donationItem,
      _$voucher,
      _$downloadable,
      _$groupedProduct,
      _$dynamicBundle,
    ]);

class _$ProductClassEnumMeta {
  const _$ProductClassEnumMeta();
  ProductClassEnum get crowdfundingProject => _$crowdfundingProject;
  ProductClassEnum get donationItem => _$donationItem;
  ProductClassEnum get voucher => _$voucher;
  ProductClassEnum get downloadable => _$downloadable;
  ProductClassEnum get groupedProduct => _$groupedProduct;
  ProductClassEnum get dynamicBundle => _$dynamicBundle;
  ProductClassEnum valueOf(String name) => _$valueOf(name);
  BuiltSet<ProductClassEnum> get values => _$values;
}

mixin _$ProductClassEnumMixin {
  // ignore: non_constant_identifier_names
  _$ProductClassEnumMeta get ProductClassEnum => const _$ProductClassEnumMeta();
}

Serializer<ProductClassEnum> _$productClassEnumSerializer =
    _$ProductClassEnumSerializer();

class _$ProductClassEnumSerializer
    implements PrimitiveSerializer<ProductClassEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'crowdfundingProject': 'crowdfunding_project',
    'donationItem': 'donation_item',
    'voucher': 'voucher',
    'downloadable': 'downloadable',
    'groupedProduct': 'grouped_product',
    'dynamicBundle': 'dynamic_bundle',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'crowdfunding_project': 'crowdfundingProject',
    'donation_item': 'donationItem',
    'voucher': 'voucher',
    'downloadable': 'downloadable',
    'grouped_product': 'groupedProduct',
    'dynamic_bundle': 'dynamicBundle',
  };

  @override
  final Iterable<Type> types = const <Type>[ProductClassEnum];
  @override
  final String wireName = 'ProductClassEnum';

  @override
  Object serialize(
    Serializers serializers,
    ProductClassEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  ProductClassEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => ProductClassEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
