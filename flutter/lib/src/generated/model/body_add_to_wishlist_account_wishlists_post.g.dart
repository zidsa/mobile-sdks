// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'body_add_to_wishlist_account_wishlists_post.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BodyAddToWishlistAccountWishlistsPost
    extends BodyAddToWishlistAccountWishlistsPost {
  @override
  final BuiltList<String> productIds;

  factory _$BodyAddToWishlistAccountWishlistsPost([
    void Function(BodyAddToWishlistAccountWishlistsPostBuilder)? updates,
  ]) => (BodyAddToWishlistAccountWishlistsPostBuilder()..update(updates))
      ._build();

  _$BodyAddToWishlistAccountWishlistsPost._({required this.productIds})
    : super._();
  @override
  BodyAddToWishlistAccountWishlistsPost rebuild(
    void Function(BodyAddToWishlistAccountWishlistsPostBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  BodyAddToWishlistAccountWishlistsPostBuilder toBuilder() =>
      BodyAddToWishlistAccountWishlistsPostBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BodyAddToWishlistAccountWishlistsPost &&
        productIds == other.productIds;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, productIds.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'BodyAddToWishlistAccountWishlistsPost',
    )..add('productIds', productIds)).toString();
  }
}

class BodyAddToWishlistAccountWishlistsPostBuilder
    implements
        Builder<
          BodyAddToWishlistAccountWishlistsPost,
          BodyAddToWishlistAccountWishlistsPostBuilder
        > {
  _$BodyAddToWishlistAccountWishlistsPost? _$v;

  ListBuilder<String>? _productIds;
  ListBuilder<String> get productIds =>
      _$this._productIds ??= ListBuilder<String>();
  set productIds(ListBuilder<String>? productIds) =>
      _$this._productIds = productIds;

  BodyAddToWishlistAccountWishlistsPostBuilder() {
    BodyAddToWishlistAccountWishlistsPost._defaults(this);
  }

  BodyAddToWishlistAccountWishlistsPostBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _productIds = $v.productIds.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BodyAddToWishlistAccountWishlistsPost other) {
    _$v = other as _$BodyAddToWishlistAccountWishlistsPost;
  }

  @override
  void update(
    void Function(BodyAddToWishlistAccountWishlistsPostBuilder)? updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  BodyAddToWishlistAccountWishlistsPost build() => _build();

  _$BodyAddToWishlistAccountWishlistsPost _build() {
    _$BodyAddToWishlistAccountWishlistsPost _$result;
    try {
      _$result =
          _$v ??
          _$BodyAddToWishlistAccountWishlistsPost._(
            productIds: productIds.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'productIds';
        productIds.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'BodyAddToWishlistAccountWishlistsPost',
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
