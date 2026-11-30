// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_wishlist.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CustomerWishlist extends CustomerWishlist {
  @override
  final int count;
  @override
  final int? page;
  @override
  final int? pageSize;
  @override
  final int pagesCount;
  @override
  final BuiltList<WishlistProduct>? results;

  factory _$CustomerWishlist([
    void Function(CustomerWishlistBuilder)? updates,
  ]) => (CustomerWishlistBuilder()..update(updates))._build();

  _$CustomerWishlist._({
    required this.count,
    this.page,
    this.pageSize,
    required this.pagesCount,
    this.results,
  }) : super._();
  @override
  CustomerWishlist rebuild(void Function(CustomerWishlistBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CustomerWishlistBuilder toBuilder() =>
      CustomerWishlistBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CustomerWishlist &&
        count == other.count &&
        page == other.page &&
        pageSize == other.pageSize &&
        pagesCount == other.pagesCount &&
        results == other.results;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, count.hashCode);
    _$hash = $jc(_$hash, page.hashCode);
    _$hash = $jc(_$hash, pageSize.hashCode);
    _$hash = $jc(_$hash, pagesCount.hashCode);
    _$hash = $jc(_$hash, results.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CustomerWishlist')
          ..add('count', count)
          ..add('page', page)
          ..add('pageSize', pageSize)
          ..add('pagesCount', pagesCount)
          ..add('results', results))
        .toString();
  }
}

class CustomerWishlistBuilder
    implements Builder<CustomerWishlist, CustomerWishlistBuilder> {
  _$CustomerWishlist? _$v;

  int? _count;
  int? get count => _$this._count;
  set count(int? count) => _$this._count = count;

  int? _page;
  int? get page => _$this._page;
  set page(int? page) => _$this._page = page;

  int? _pageSize;
  int? get pageSize => _$this._pageSize;
  set pageSize(int? pageSize) => _$this._pageSize = pageSize;

  int? _pagesCount;
  int? get pagesCount => _$this._pagesCount;
  set pagesCount(int? pagesCount) => _$this._pagesCount = pagesCount;

  ListBuilder<WishlistProduct>? _results;
  ListBuilder<WishlistProduct> get results =>
      _$this._results ??= ListBuilder<WishlistProduct>();
  set results(ListBuilder<WishlistProduct>? results) =>
      _$this._results = results;

  CustomerWishlistBuilder() {
    CustomerWishlist._defaults(this);
  }

  CustomerWishlistBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _count = $v.count;
      _page = $v.page;
      _pageSize = $v.pageSize;
      _pagesCount = $v.pagesCount;
      _results = $v.results?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CustomerWishlist other) {
    _$v = other as _$CustomerWishlist;
  }

  @override
  void update(void Function(CustomerWishlistBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CustomerWishlist build() => _build();

  _$CustomerWishlist _build() {
    _$CustomerWishlist _$result;
    try {
      _$result =
          _$v ??
          _$CustomerWishlist._(
            count: BuiltValueNullFieldError.checkNotNull(
              count,
              r'CustomerWishlist',
              'count',
            ),
            page: page,
            pageSize: pageSize,
            pagesCount: BuiltValueNullFieldError.checkNotNull(
              pagesCount,
              r'CustomerWishlist',
              'pagesCount',
            ),
            results: _results?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'results';
        _results?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'CustomerWishlist',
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
