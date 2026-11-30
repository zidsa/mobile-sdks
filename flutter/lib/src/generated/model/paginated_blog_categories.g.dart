// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paginated_blog_categories.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PaginatedBlogCategories extends PaginatedBlogCategories {
  @override
  final int count;
  @override
  final int? page;
  @override
  final int? pageSize;
  @override
  final int pagesCount;
  @override
  final BuiltList<BlogCategory>? results;

  factory _$PaginatedBlogCategories([
    void Function(PaginatedBlogCategoriesBuilder)? updates,
  ]) => (PaginatedBlogCategoriesBuilder()..update(updates))._build();

  _$PaginatedBlogCategories._({
    required this.count,
    this.page,
    this.pageSize,
    required this.pagesCount,
    this.results,
  }) : super._();
  @override
  PaginatedBlogCategories rebuild(
    void Function(PaginatedBlogCategoriesBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  PaginatedBlogCategoriesBuilder toBuilder() =>
      PaginatedBlogCategoriesBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PaginatedBlogCategories &&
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
    return (newBuiltValueToStringHelper(r'PaginatedBlogCategories')
          ..add('count', count)
          ..add('page', page)
          ..add('pageSize', pageSize)
          ..add('pagesCount', pagesCount)
          ..add('results', results))
        .toString();
  }
}

class PaginatedBlogCategoriesBuilder
    implements
        Builder<PaginatedBlogCategories, PaginatedBlogCategoriesBuilder> {
  _$PaginatedBlogCategories? _$v;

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

  ListBuilder<BlogCategory>? _results;
  ListBuilder<BlogCategory> get results =>
      _$this._results ??= ListBuilder<BlogCategory>();
  set results(ListBuilder<BlogCategory>? results) => _$this._results = results;

  PaginatedBlogCategoriesBuilder() {
    PaginatedBlogCategories._defaults(this);
  }

  PaginatedBlogCategoriesBuilder get _$this {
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
  void replace(PaginatedBlogCategories other) {
    _$v = other as _$PaginatedBlogCategories;
  }

  @override
  void update(void Function(PaginatedBlogCategoriesBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PaginatedBlogCategories build() => _build();

  _$PaginatedBlogCategories _build() {
    _$PaginatedBlogCategories _$result;
    try {
      _$result =
          _$v ??
          _$PaginatedBlogCategories._(
            count: BuiltValueNullFieldError.checkNotNull(
              count,
              r'PaginatedBlogCategories',
              'count',
            ),
            page: page,
            pageSize: pageSize,
            pagesCount: BuiltValueNullFieldError.checkNotNull(
              pagesCount,
              r'PaginatedBlogCategories',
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
          r'PaginatedBlogCategories',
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
