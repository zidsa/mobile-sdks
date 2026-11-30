// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gifting_product.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$GiftingProduct extends GiftingProduct {
  @override
  final GiftingProductCategory? category;
  @override
  final int? displayOrder;
  @override
  final String? formattedPrice;
  @override
  final String id;
  @override
  final String? image;
  @override
  final bool? isFree;
  @override
  final String kind;
  @override
  final String name;
  @override
  final JsonObject? price;
  @override
  final GiftingProductStock? stock;

  factory _$GiftingProduct([void Function(GiftingProductBuilder)? updates]) =>
      (GiftingProductBuilder()..update(updates))._build();

  _$GiftingProduct._({
    this.category,
    this.displayOrder,
    this.formattedPrice,
    required this.id,
    this.image,
    this.isFree,
    required this.kind,
    required this.name,
    this.price,
    this.stock,
  }) : super._();
  @override
  GiftingProduct rebuild(void Function(GiftingProductBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GiftingProductBuilder toBuilder() => GiftingProductBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GiftingProduct &&
        category == other.category &&
        displayOrder == other.displayOrder &&
        formattedPrice == other.formattedPrice &&
        id == other.id &&
        image == other.image &&
        isFree == other.isFree &&
        kind == other.kind &&
        name == other.name &&
        price == other.price &&
        stock == other.stock;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, category.hashCode);
    _$hash = $jc(_$hash, displayOrder.hashCode);
    _$hash = $jc(_$hash, formattedPrice.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, image.hashCode);
    _$hash = $jc(_$hash, isFree.hashCode);
    _$hash = $jc(_$hash, kind.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, price.hashCode);
    _$hash = $jc(_$hash, stock.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GiftingProduct')
          ..add('category', category)
          ..add('displayOrder', displayOrder)
          ..add('formattedPrice', formattedPrice)
          ..add('id', id)
          ..add('image', image)
          ..add('isFree', isFree)
          ..add('kind', kind)
          ..add('name', name)
          ..add('price', price)
          ..add('stock', stock))
        .toString();
  }
}

class GiftingProductBuilder
    implements Builder<GiftingProduct, GiftingProductBuilder> {
  _$GiftingProduct? _$v;

  GiftingProductCategoryBuilder? _category;
  GiftingProductCategoryBuilder get category =>
      _$this._category ??= GiftingProductCategoryBuilder();
  set category(GiftingProductCategoryBuilder? category) =>
      _$this._category = category;

  int? _displayOrder;
  int? get displayOrder => _$this._displayOrder;
  set displayOrder(int? displayOrder) => _$this._displayOrder = displayOrder;

  String? _formattedPrice;
  String? get formattedPrice => _$this._formattedPrice;
  set formattedPrice(String? formattedPrice) =>
      _$this._formattedPrice = formattedPrice;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _image;
  String? get image => _$this._image;
  set image(String? image) => _$this._image = image;

  bool? _isFree;
  bool? get isFree => _$this._isFree;
  set isFree(bool? isFree) => _$this._isFree = isFree;

  String? _kind;
  String? get kind => _$this._kind;
  set kind(String? kind) => _$this._kind = kind;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  JsonObject? _price;
  JsonObject? get price => _$this._price;
  set price(JsonObject? price) => _$this._price = price;

  GiftingProductStockBuilder? _stock;
  GiftingProductStockBuilder get stock =>
      _$this._stock ??= GiftingProductStockBuilder();
  set stock(GiftingProductStockBuilder? stock) => _$this._stock = stock;

  GiftingProductBuilder() {
    GiftingProduct._defaults(this);
  }

  GiftingProductBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _category = $v.category?.toBuilder();
      _displayOrder = $v.displayOrder;
      _formattedPrice = $v.formattedPrice;
      _id = $v.id;
      _image = $v.image;
      _isFree = $v.isFree;
      _kind = $v.kind;
      _name = $v.name;
      _price = $v.price;
      _stock = $v.stock?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GiftingProduct other) {
    _$v = other as _$GiftingProduct;
  }

  @override
  void update(void Function(GiftingProductBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GiftingProduct build() => _build();

  _$GiftingProduct _build() {
    _$GiftingProduct _$result;
    try {
      _$result =
          _$v ??
          _$GiftingProduct._(
            category: _category?.build(),
            displayOrder: displayOrder,
            formattedPrice: formattedPrice,
            id: BuiltValueNullFieldError.checkNotNull(
              id,
              r'GiftingProduct',
              'id',
            ),
            image: image,
            isFree: isFree,
            kind: BuiltValueNullFieldError.checkNotNull(
              kind,
              r'GiftingProduct',
              'kind',
            ),
            name: BuiltValueNullFieldError.checkNotNull(
              name,
              r'GiftingProduct',
              'name',
            ),
            price: price,
            stock: _stock?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'category';
        _category?.build();

        _$failedField = 'stock';
        _stock?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'GiftingProduct',
          _$failedField,
          e.toString(),
        );
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
