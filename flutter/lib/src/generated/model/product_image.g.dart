// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_image.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ProductImage extends ProductImage {
  @override
  final String? altText;
  @override
  final int displayOrder;
  @override
  final String id;
  @override
  final ImageURLs image;

  factory _$ProductImage([void Function(ProductImageBuilder)? updates]) =>
      (ProductImageBuilder()..update(updates))._build();

  _$ProductImage._({
    this.altText,
    required this.displayOrder,
    required this.id,
    required this.image,
  }) : super._();
  @override
  ProductImage rebuild(void Function(ProductImageBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ProductImageBuilder toBuilder() => ProductImageBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ProductImage &&
        altText == other.altText &&
        displayOrder == other.displayOrder &&
        id == other.id &&
        image == other.image;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, altText.hashCode);
    _$hash = $jc(_$hash, displayOrder.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, image.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ProductImage')
          ..add('altText', altText)
          ..add('displayOrder', displayOrder)
          ..add('id', id)
          ..add('image', image))
        .toString();
  }
}

class ProductImageBuilder
    implements Builder<ProductImage, ProductImageBuilder> {
  _$ProductImage? _$v;

  String? _altText;
  String? get altText => _$this._altText;
  set altText(String? altText) => _$this._altText = altText;

  int? _displayOrder;
  int? get displayOrder => _$this._displayOrder;
  set displayOrder(int? displayOrder) => _$this._displayOrder = displayOrder;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  ImageURLsBuilder? _image;
  ImageURLsBuilder get image => _$this._image ??= ImageURLsBuilder();
  set image(ImageURLsBuilder? image) => _$this._image = image;

  ProductImageBuilder() {
    ProductImage._defaults(this);
  }

  ProductImageBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _altText = $v.altText;
      _displayOrder = $v.displayOrder;
      _id = $v.id;
      _image = $v.image.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ProductImage other) {
    _$v = other as _$ProductImage;
  }

  @override
  void update(void Function(ProductImageBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ProductImage build() => _build();

  _$ProductImage _build() {
    _$ProductImage _$result;
    try {
      _$result =
          _$v ??
          _$ProductImage._(
            altText: altText,
            displayOrder: BuiltValueNullFieldError.checkNotNull(
              displayOrder,
              r'ProductImage',
              'displayOrder',
            ),
            id: BuiltValueNullFieldError.checkNotNull(
              id,
              r'ProductImage',
              'id',
            ),
            image: image.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'image';
        image.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ProductImage',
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
