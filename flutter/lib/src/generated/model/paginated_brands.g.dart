// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paginated_brands.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PaginatedBrands extends PaginatedBrands {
  @override
  final int count;
  @override
  final int? page;
  @override
  final int? pageSize;
  @override
  final int pagesCount;
  @override
  final BuiltList<Brand> results;

  factory _$PaginatedBrands([void Function(PaginatedBrandsBuilder)? updates]) =>
      (PaginatedBrandsBuilder()..update(updates))._build();

  _$PaginatedBrands._({
    required this.count,
    this.page,
    this.pageSize,
    required this.pagesCount,
    required this.results,
  }) : super._();
  @override
  PaginatedBrands rebuild(void Function(PaginatedBrandsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PaginatedBrandsBuilder toBuilder() => PaginatedBrandsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PaginatedBrands &&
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
    return (newBuiltValueToStringHelper(r'PaginatedBrands')
          ..add('count', count)
          ..add('page', page)
          ..add('pageSize', pageSize)
          ..add('pagesCount', pagesCount)
          ..add('results', results))
        .toString();
  }
}

class PaginatedBrandsBuilder
    implements Builder<PaginatedBrands, PaginatedBrandsBuilder> {
  _$PaginatedBrands? _$v;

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

  ListBuilder<Brand>? _results;
  ListBuilder<Brand> get results => _$this._results ??= ListBuilder<Brand>();
  set results(ListBuilder<Brand>? results) => _$this._results = results;

  PaginatedBrandsBuilder() {
    PaginatedBrands._defaults(this);
  }

  PaginatedBrandsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _count = $v.count;
      _page = $v.page;
      _pageSize = $v.pageSize;
      _pagesCount = $v.pagesCount;
      _results = $v.results.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PaginatedBrands other) {
    _$v = other as _$PaginatedBrands;
  }

  @override
  void update(void Function(PaginatedBrandsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PaginatedBrands build() => _build();

  _$PaginatedBrands _build() {
    _$PaginatedBrands _$result;
    try {
      _$result =
          _$v ??
          _$PaginatedBrands._(
            count: BuiltValueNullFieldError.checkNotNull(
              count,
              r'PaginatedBrands',
              'count',
            ),
            page: page,
            pageSize: pageSize,
            pagesCount: BuiltValueNullFieldError.checkNotNull(
              pagesCount,
              r'PaginatedBrands',
              'pagesCount',
            ),
            results: results.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'results';
        results.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'PaginatedBrands',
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
