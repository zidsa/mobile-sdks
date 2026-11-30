// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paginated_blog_posts.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PaginatedBlogPosts extends PaginatedBlogPosts {
  @override
  final int count;
  @override
  final int? page;
  @override
  final int? pageSize;
  @override
  final int pagesCount;
  @override
  final BuiltList<BlogPost>? results;

  factory _$PaginatedBlogPosts([
    void Function(PaginatedBlogPostsBuilder)? updates,
  ]) => (PaginatedBlogPostsBuilder()..update(updates))._build();

  _$PaginatedBlogPosts._({
    required this.count,
    this.page,
    this.pageSize,
    required this.pagesCount,
    this.results,
  }) : super._();
  @override
  PaginatedBlogPosts rebuild(
    void Function(PaginatedBlogPostsBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  PaginatedBlogPostsBuilder toBuilder() =>
      PaginatedBlogPostsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PaginatedBlogPosts &&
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
    return (newBuiltValueToStringHelper(r'PaginatedBlogPosts')
          ..add('count', count)
          ..add('page', page)
          ..add('pageSize', pageSize)
          ..add('pagesCount', pagesCount)
          ..add('results', results))
        .toString();
  }
}

class PaginatedBlogPostsBuilder
    implements Builder<PaginatedBlogPosts, PaginatedBlogPostsBuilder> {
  _$PaginatedBlogPosts? _$v;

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

  ListBuilder<BlogPost>? _results;
  ListBuilder<BlogPost> get results =>
      _$this._results ??= ListBuilder<BlogPost>();
  set results(ListBuilder<BlogPost>? results) => _$this._results = results;

  PaginatedBlogPostsBuilder() {
    PaginatedBlogPosts._defaults(this);
  }

  PaginatedBlogPostsBuilder get _$this {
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
  void replace(PaginatedBlogPosts other) {
    _$v = other as _$PaginatedBlogPosts;
  }

  @override
  void update(void Function(PaginatedBlogPostsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PaginatedBlogPosts build() => _build();

  _$PaginatedBlogPosts _build() {
    _$PaginatedBlogPosts _$result;
    try {
      _$result =
          _$v ??
          _$PaginatedBlogPosts._(
            count: BuiltValueNullFieldError.checkNotNull(
              count,
              r'PaginatedBlogPosts',
              'count',
            ),
            page: page,
            pageSize: pageSize,
            pagesCount: BuiltValueNullFieldError.checkNotNull(
              pagesCount,
              r'PaginatedBlogPosts',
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
          r'PaginatedBlogPosts',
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
