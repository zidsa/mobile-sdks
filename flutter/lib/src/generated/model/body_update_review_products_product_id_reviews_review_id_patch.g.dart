// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'body_update_review_products_product_id_reviews_review_id_patch.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BodyUpdateReviewProductsProductIdReviewsReviewIdPatch
    extends BodyUpdateReviewProductsProductIdReviewsReviewIdPatch {
  @override
  final bool? appendExtraImages;
  @override
  final String? comment;
  @override
  final BuiltList<String>? deletedImages;
  @override
  final BuiltList<String>? images;
  @override
  final bool? isAnonymous;
  @override
  final int rating;

  factory _$BodyUpdateReviewProductsProductIdReviewsReviewIdPatch([
    void Function(BodyUpdateReviewProductsProductIdReviewsReviewIdPatchBuilder)?
    updates,
  ]) =>
      (BodyUpdateReviewProductsProductIdReviewsReviewIdPatchBuilder()
            ..update(updates))
          ._build();

  _$BodyUpdateReviewProductsProductIdReviewsReviewIdPatch._({
    this.appendExtraImages,
    this.comment,
    this.deletedImages,
    this.images,
    this.isAnonymous,
    required this.rating,
  }) : super._();
  @override
  BodyUpdateReviewProductsProductIdReviewsReviewIdPatch rebuild(
    void Function(BodyUpdateReviewProductsProductIdReviewsReviewIdPatchBuilder)
    updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  BodyUpdateReviewProductsProductIdReviewsReviewIdPatchBuilder toBuilder() =>
      BodyUpdateReviewProductsProductIdReviewsReviewIdPatchBuilder()
        ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BodyUpdateReviewProductsProductIdReviewsReviewIdPatch &&
        appendExtraImages == other.appendExtraImages &&
        comment == other.comment &&
        deletedImages == other.deletedImages &&
        images == other.images &&
        isAnonymous == other.isAnonymous &&
        rating == other.rating;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, appendExtraImages.hashCode);
    _$hash = $jc(_$hash, comment.hashCode);
    _$hash = $jc(_$hash, deletedImages.hashCode);
    _$hash = $jc(_$hash, images.hashCode);
    _$hash = $jc(_$hash, isAnonymous.hashCode);
    _$hash = $jc(_$hash, rating.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'BodyUpdateReviewProductsProductIdReviewsReviewIdPatch',
          )
          ..add('appendExtraImages', appendExtraImages)
          ..add('comment', comment)
          ..add('deletedImages', deletedImages)
          ..add('images', images)
          ..add('isAnonymous', isAnonymous)
          ..add('rating', rating))
        .toString();
  }
}

class BodyUpdateReviewProductsProductIdReviewsReviewIdPatchBuilder
    implements
        Builder<
          BodyUpdateReviewProductsProductIdReviewsReviewIdPatch,
          BodyUpdateReviewProductsProductIdReviewsReviewIdPatchBuilder
        > {
  _$BodyUpdateReviewProductsProductIdReviewsReviewIdPatch? _$v;

  bool? _appendExtraImages;
  bool? get appendExtraImages => _$this._appendExtraImages;
  set appendExtraImages(bool? appendExtraImages) =>
      _$this._appendExtraImages = appendExtraImages;

  String? _comment;
  String? get comment => _$this._comment;
  set comment(String? comment) => _$this._comment = comment;

  ListBuilder<String>? _deletedImages;
  ListBuilder<String> get deletedImages =>
      _$this._deletedImages ??= ListBuilder<String>();
  set deletedImages(ListBuilder<String>? deletedImages) =>
      _$this._deletedImages = deletedImages;

  ListBuilder<String>? _images;
  ListBuilder<String> get images => _$this._images ??= ListBuilder<String>();
  set images(ListBuilder<String>? images) => _$this._images = images;

  bool? _isAnonymous;
  bool? get isAnonymous => _$this._isAnonymous;
  set isAnonymous(bool? isAnonymous) => _$this._isAnonymous = isAnonymous;

  int? _rating;
  int? get rating => _$this._rating;
  set rating(int? rating) => _$this._rating = rating;

  BodyUpdateReviewProductsProductIdReviewsReviewIdPatchBuilder() {
    BodyUpdateReviewProductsProductIdReviewsReviewIdPatch._defaults(this);
  }

  BodyUpdateReviewProductsProductIdReviewsReviewIdPatchBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _appendExtraImages = $v.appendExtraImages;
      _comment = $v.comment;
      _deletedImages = $v.deletedImages?.toBuilder();
      _images = $v.images?.toBuilder();
      _isAnonymous = $v.isAnonymous;
      _rating = $v.rating;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BodyUpdateReviewProductsProductIdReviewsReviewIdPatch other) {
    _$v = other as _$BodyUpdateReviewProductsProductIdReviewsReviewIdPatch;
  }

  @override
  void update(
    void Function(BodyUpdateReviewProductsProductIdReviewsReviewIdPatchBuilder)?
    updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  BodyUpdateReviewProductsProductIdReviewsReviewIdPatch build() => _build();

  _$BodyUpdateReviewProductsProductIdReviewsReviewIdPatch _build() {
    _$BodyUpdateReviewProductsProductIdReviewsReviewIdPatch _$result;
    try {
      _$result =
          _$v ??
          _$BodyUpdateReviewProductsProductIdReviewsReviewIdPatch._(
            appendExtraImages: appendExtraImages,
            comment: comment,
            deletedImages: _deletedImages?.build(),
            images: _images?.build(),
            isAnonymous: isAnonymous,
            rating: BuiltValueNullFieldError.checkNotNull(
              rating,
              r'BodyUpdateReviewProductsProductIdReviewsReviewIdPatch',
              'rating',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'deletedImages';
        _deletedImages?.build();
        _$failedField = 'images';
        _images?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'BodyUpdateReviewProductsProductIdReviewsReviewIdPatch',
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
