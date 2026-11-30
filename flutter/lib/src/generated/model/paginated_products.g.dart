// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paginated_products.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PaginatedProducts extends PaginatedProducts {
  @override
  final int count;
  @override
  final BuiltMap<String, JsonObject?>? filters;
  @override
  final int? page;
  @override
  final int? pageSize;
  @override
  final int pagesCount;
  @override
  final BuiltList<JsonObject?>? results;

  factory _$PaginatedProducts([
    void Function(PaginatedProductsBuilder)? updates,
  ]) => (PaginatedProductsBuilder()..update(updates))._build();

  _$PaginatedProducts._({
    required this.count,
    this.filters,
    this.page,
    this.pageSize,
    required this.pagesCount,
    this.results,
  }) : super._();
  @override
  PaginatedProducts rebuild(void Function(PaginatedProductsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PaginatedProductsBuilder toBuilder() =>
      PaginatedProductsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PaginatedProducts &&
        count == other.count &&
        filters == other.filters &&
        page == other.page &&
        pageSize == other.pageSize &&
        pagesCount == other.pagesCount &&
        results == other.results;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, count.hashCode);
    _$hash = $jc(_$hash, filters.hashCode);
    _$hash = $jc(_$hash, page.hashCode);
    _$hash = $jc(_$hash, pageSize.hashCode);
    _$hash = $jc(_$hash, pagesCount.hashCode);
    _$hash = $jc(_$hash, results.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PaginatedProducts')
          ..add('count', count)
          ..add('filters', filters)
          ..add('page', page)
          ..add('pageSize', pageSize)
          ..add('pagesCount', pagesCount)
          ..add('results', results))
        .toString();
  }
}

class PaginatedProductsBuilder
    implements Builder<PaginatedProducts, PaginatedProductsBuilder> {
  _$PaginatedProducts? _$v;

  int? _count;
  int? get count => _$this._count;
  set count(int? count) => _$this._count = count;

  MapBuilder<String, JsonObject?>? _filters;
  MapBuilder<String, JsonObject?> get filters =>
      _$this._filters ??= MapBuilder<String, JsonObject?>();
  set filters(MapBuilder<String, JsonObject?>? filters) =>
      _$this._filters = filters;

  int? _page;
  int? get page => _$this._page;
  set page(int? page) => _$this._page = page;

  int? _pageSize;
  int? get pageSize => _$this._pageSize;
  set pageSize(int? pageSize) => _$this._pageSize = pageSize;

  int? _pagesCount;
  int? get pagesCount => _$this._pagesCount;
  set pagesCount(int? pagesCount) => _$this._pagesCount = pagesCount;

  ListBuilder<JsonObject?>? _results;
  ListBuilder<JsonObject?> get results =>
      _$this._results ??= ListBuilder<JsonObject?>();
  set results(ListBuilder<JsonObject?>? results) => _$this._results = results;

  PaginatedProductsBuilder() {
    PaginatedProducts._defaults(this);
  }

  PaginatedProductsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _count = $v.count;
      _filters = $v.filters?.toBuilder();
      _page = $v.page;
      _pageSize = $v.pageSize;
      _pagesCount = $v.pagesCount;
      _results = $v.results?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PaginatedProducts other) {
    _$v = other as _$PaginatedProducts;
  }

  @override
  void update(void Function(PaginatedProductsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PaginatedProducts build() => _build();

  _$PaginatedProducts _build() {
    _$PaginatedProducts _$result;
    try {
      _$result =
          _$v ??
          _$PaginatedProducts._(
            count: BuiltValueNullFieldError.checkNotNull(
              count,
              r'PaginatedProducts',
              'count',
            ),
            filters: _filters?.build(),
            page: page,
            pageSize: pageSize,
            pagesCount: BuiltValueNullFieldError.checkNotNull(
              pagesCount,
              r'PaginatedProducts',
              'pagesCount',
            ),
            results: _results?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'filters';
        _filters?.build();

        _$failedField = 'results';
        _results?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'PaginatedProducts',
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
