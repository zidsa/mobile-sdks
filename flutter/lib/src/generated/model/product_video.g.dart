// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_video.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ProductVideo extends ProductVideo {
  @override
  final String? altText;
  @override
  final int displayOrder;
  @override
  final String id;
  @override
  final ImageURLs image;
  @override
  final String link;
  @override
  final String provider;

  factory _$ProductVideo([void Function(ProductVideoBuilder)? updates]) =>
      (ProductVideoBuilder()..update(updates))._build();

  _$ProductVideo._({
    this.altText,
    required this.displayOrder,
    required this.id,
    required this.image,
    required this.link,
    required this.provider,
  }) : super._();
  @override
  ProductVideo rebuild(void Function(ProductVideoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ProductVideoBuilder toBuilder() => ProductVideoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ProductVideo &&
        altText == other.altText &&
        displayOrder == other.displayOrder &&
        id == other.id &&
        image == other.image &&
        link == other.link &&
        provider == other.provider;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, altText.hashCode);
    _$hash = $jc(_$hash, displayOrder.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, image.hashCode);
    _$hash = $jc(_$hash, link.hashCode);
    _$hash = $jc(_$hash, provider.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ProductVideo')
          ..add('altText', altText)
          ..add('displayOrder', displayOrder)
          ..add('id', id)
          ..add('image', image)
          ..add('link', link)
          ..add('provider', provider))
        .toString();
  }
}

class ProductVideoBuilder
    implements Builder<ProductVideo, ProductVideoBuilder> {
  _$ProductVideo? _$v;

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

  String? _link;
  String? get link => _$this._link;
  set link(String? link) => _$this._link = link;

  String? _provider;
  String? get provider => _$this._provider;
  set provider(String? provider) => _$this._provider = provider;

  ProductVideoBuilder() {
    ProductVideo._defaults(this);
  }

  ProductVideoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _altText = $v.altText;
      _displayOrder = $v.displayOrder;
      _id = $v.id;
      _image = $v.image.toBuilder();
      _link = $v.link;
      _provider = $v.provider;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ProductVideo other) {
    _$v = other as _$ProductVideo;
  }

  @override
  void update(void Function(ProductVideoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ProductVideo build() => _build();

  _$ProductVideo _build() {
    _$ProductVideo _$result;
    try {
      _$result =
          _$v ??
          _$ProductVideo._(
            altText: altText,
            displayOrder: BuiltValueNullFieldError.checkNotNull(
              displayOrder,
              r'ProductVideo',
              'displayOrder',
            ),
            id: BuiltValueNullFieldError.checkNotNull(
              id,
              r'ProductVideo',
              'id',
            ),
            image: image.build(),
            link: BuiltValueNullFieldError.checkNotNull(
              link,
              r'ProductVideo',
              'link',
            ),
            provider: BuiltValueNullFieldError.checkNotNull(
              provider,
              r'ProductVideo',
              'provider',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'image';
        image.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ProductVideo',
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
