// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paginated_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PaginatedResponse extends PaginatedResponse {
  @override
  final int count;
  @override
  final int? page;
  @override
  final int? pageSize;
  @override
  final int pagesCount;
  @override
  final BuiltList<JsonObject?> results;

  factory _$PaginatedResponse([
    void Function(PaginatedResponseBuilder)? updates,
  ]) => (PaginatedResponseBuilder()..update(updates))._build();

  _$PaginatedResponse._({
    required this.count,
    this.page,
    this.pageSize,
    required this.pagesCount,
    required this.results,
  }) : super._();
  @override
  PaginatedResponse rebuild(void Function(PaginatedResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PaginatedResponseBuilder toBuilder() =>
      PaginatedResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PaginatedResponse &&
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
    return (newBuiltValueToStringHelper(r'PaginatedResponse')
          ..add('count', count)
          ..add('page', page)
          ..add('pageSize', pageSize)
          ..add('pagesCount', pagesCount)
          ..add('results', results))
        .toString();
  }
}

class PaginatedResponseBuilder
    implements Builder<PaginatedResponse, PaginatedResponseBuilder> {
  _$PaginatedResponse? _$v;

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

  ListBuilder<JsonObject?>? _results;
  ListBuilder<JsonObject?> get results =>
      _$this._results ??= ListBuilder<JsonObject?>();
  set results(ListBuilder<JsonObject?>? results) => _$this._results = results;

  PaginatedResponseBuilder() {
    PaginatedResponse._defaults(this);
  }

  PaginatedResponseBuilder get _$this {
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
  void replace(PaginatedResponse other) {
    _$v = other as _$PaginatedResponse;
  }

  @override
  void update(void Function(PaginatedResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PaginatedResponse build() => _build();

  _$PaginatedResponse _build() {
    _$PaginatedResponse _$result;
    try {
      _$result =
          _$v ??
          _$PaginatedResponse._(
            count: BuiltValueNullFieldError.checkNotNull(
              count,
              r'PaginatedResponse',
              'count',
            ),
            page: page,
            pageSize: pageSize,
            pagesCount: BuiltValueNullFieldError.checkNotNull(
              pagesCount,
              r'PaginatedResponse',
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
          r'PaginatedResponse',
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
