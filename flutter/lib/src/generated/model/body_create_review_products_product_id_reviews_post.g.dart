// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'body_create_review_products_product_id_reviews_post.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BodyCreateReviewProductsProductIdReviewsPost
    extends BodyCreateReviewProductsProductIdReviewsPost {
  @override
  final String? comment;
  @override
  final BuiltList<String>? images;
  @override
  final bool? isAnonymous;
  @override
  final int? orderId;
  @override
  final int rating;

  factory _$BodyCreateReviewProductsProductIdReviewsPost([
    void Function(BodyCreateReviewProductsProductIdReviewsPostBuilder)? updates,
  ]) => (BodyCreateReviewProductsProductIdReviewsPostBuilder()..update(updates))
      ._build();

  _$BodyCreateReviewProductsProductIdReviewsPost._({
    this.comment,
    this.images,
    this.isAnonymous,
    this.orderId,
    required this.rating,
  }) : super._();
  @override
  BodyCreateReviewProductsProductIdReviewsPost rebuild(
    void Function(BodyCreateReviewProductsProductIdReviewsPostBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  BodyCreateReviewProductsProductIdReviewsPostBuilder toBuilder() =>
      BodyCreateReviewProductsProductIdReviewsPostBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BodyCreateReviewProductsProductIdReviewsPost &&
        comment == other.comment &&
        images == other.images &&
        isAnonymous == other.isAnonymous &&
        orderId == other.orderId &&
        rating == other.rating;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, comment.hashCode);
    _$hash = $jc(_$hash, images.hashCode);
    _$hash = $jc(_$hash, isAnonymous.hashCode);
    _$hash = $jc(_$hash, orderId.hashCode);
    _$hash = $jc(_$hash, rating.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'BodyCreateReviewProductsProductIdReviewsPost',
          )
          ..add('comment', comment)
          ..add('images', images)
          ..add('isAnonymous', isAnonymous)
          ..add('orderId', orderId)
          ..add('rating', rating))
        .toString();
  }
}

class BodyCreateReviewProductsProductIdReviewsPostBuilder
    implements
        Builder<
          BodyCreateReviewProductsProductIdReviewsPost,
          BodyCreateReviewProductsProductIdReviewsPostBuilder
        > {
  _$BodyCreateReviewProductsProductIdReviewsPost? _$v;

  String? _comment;
  String? get comment => _$this._comment;
  set comment(String? comment) => _$this._comment = comment;

  ListBuilder<String>? _images;
  ListBuilder<String> get images => _$this._images ??= ListBuilder<String>();
  set images(ListBuilder<String>? images) => _$this._images = images;

  bool? _isAnonymous;
  bool? get isAnonymous => _$this._isAnonymous;
  set isAnonymous(bool? isAnonymous) => _$this._isAnonymous = isAnonymous;

  int? _orderId;
  int? get orderId => _$this._orderId;
  set orderId(int? orderId) => _$this._orderId = orderId;

  int? _rating;
  int? get rating => _$this._rating;
  set rating(int? rating) => _$this._rating = rating;

  BodyCreateReviewProductsProductIdReviewsPostBuilder() {
    BodyCreateReviewProductsProductIdReviewsPost._defaults(this);
  }

  BodyCreateReviewProductsProductIdReviewsPostBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _comment = $v.comment;
      _images = $v.images?.toBuilder();
      _isAnonymous = $v.isAnonymous;
      _orderId = $v.orderId;
      _rating = $v.rating;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BodyCreateReviewProductsProductIdReviewsPost other) {
    _$v = other as _$BodyCreateReviewProductsProductIdReviewsPost;
  }

  @override
  void update(
    void Function(BodyCreateReviewProductsProductIdReviewsPostBuilder)? updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  BodyCreateReviewProductsProductIdReviewsPost build() => _build();

  _$BodyCreateReviewProductsProductIdReviewsPost _build() {
    _$BodyCreateReviewProductsProductIdReviewsPost _$result;
    try {
      _$result =
          _$v ??
          _$BodyCreateReviewProductsProductIdReviewsPost._(
            comment: comment,
            images: _images?.build(),
            isAnonymous: isAnonymous,
            orderId: orderId,
            rating: BuiltValueNullFieldError.checkNotNull(
              rating,
              r'BodyCreateReviewProductsProductIdReviewsPost',
              'rating',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'images';
        _images?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'BodyCreateReviewProductsProductIdReviewsPost',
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
