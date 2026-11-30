// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_pagination.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SearchPagination extends SearchPagination {
  @override
  final String? cursor;
  @override
  final bool hasNextPage;
  @override
  final int? totalCount;

  factory _$SearchPagination([
    void Function(SearchPaginationBuilder)? updates,
  ]) => (SearchPaginationBuilder()..update(updates))._build();

  _$SearchPagination._({
    this.cursor,
    required this.hasNextPage,
    this.totalCount,
  }) : super._();
  @override
  SearchPagination rebuild(void Function(SearchPaginationBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SearchPaginationBuilder toBuilder() =>
      SearchPaginationBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SearchPagination &&
        cursor == other.cursor &&
        hasNextPage == other.hasNextPage &&
        totalCount == other.totalCount;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, cursor.hashCode);
    _$hash = $jc(_$hash, hasNextPage.hashCode);
    _$hash = $jc(_$hash, totalCount.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SearchPagination')
          ..add('cursor', cursor)
          ..add('hasNextPage', hasNextPage)
          ..add('totalCount', totalCount))
        .toString();
  }
}

class SearchPaginationBuilder
    implements Builder<SearchPagination, SearchPaginationBuilder> {
  _$SearchPagination? _$v;

  String? _cursor;
  String? get cursor => _$this._cursor;
  set cursor(String? cursor) => _$this._cursor = cursor;

  bool? _hasNextPage;
  bool? get hasNextPage => _$this._hasNextPage;
  set hasNextPage(bool? hasNextPage) => _$this._hasNextPage = hasNextPage;

  int? _totalCount;
  int? get totalCount => _$this._totalCount;
  set totalCount(int? totalCount) => _$this._totalCount = totalCount;

  SearchPaginationBuilder() {
    SearchPagination._defaults(this);
  }

  SearchPaginationBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _cursor = $v.cursor;
      _hasNextPage = $v.hasNextPage;
      _totalCount = $v.totalCount;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SearchPagination other) {
    _$v = other as _$SearchPagination;
  }

  @override
  void update(void Function(SearchPaginationBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SearchPagination build() => _build();

  _$SearchPagination _build() {
    final _$result =
        _$v ??
        _$SearchPagination._(
          cursor: cursor,
          hasNextPage: BuiltValueNullFieldError.checkNotNull(
            hasNextPage,
            r'SearchPagination',
            'hasNextPage',
          ),
          totalCount: totalCount,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
