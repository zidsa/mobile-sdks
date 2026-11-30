// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SearchRequest extends SearchRequest {
  @override
  final SearchFilters? filters;
  @override
  final PaginationRequest? pagination;
  @override
  final String? query;

  factory _$SearchRequest([void Function(SearchRequestBuilder)? updates]) =>
      (SearchRequestBuilder()..update(updates))._build();

  _$SearchRequest._({this.filters, this.pagination, this.query}) : super._();
  @override
  SearchRequest rebuild(void Function(SearchRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SearchRequestBuilder toBuilder() => SearchRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SearchRequest &&
        filters == other.filters &&
        pagination == other.pagination &&
        query == other.query;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, filters.hashCode);
    _$hash = $jc(_$hash, pagination.hashCode);
    _$hash = $jc(_$hash, query.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SearchRequest')
          ..add('filters', filters)
          ..add('pagination', pagination)
          ..add('query', query))
        .toString();
  }
}

class SearchRequestBuilder
    implements Builder<SearchRequest, SearchRequestBuilder> {
  _$SearchRequest? _$v;

  SearchFiltersBuilder? _filters;
  SearchFiltersBuilder get filters =>
      _$this._filters ??= SearchFiltersBuilder();
  set filters(SearchFiltersBuilder? filters) => _$this._filters = filters;

  PaginationRequestBuilder? _pagination;
  PaginationRequestBuilder get pagination =>
      _$this._pagination ??= PaginationRequestBuilder();
  set pagination(PaginationRequestBuilder? pagination) =>
      _$this._pagination = pagination;

  String? _query;
  String? get query => _$this._query;
  set query(String? query) => _$this._query = query;

  SearchRequestBuilder() {
    SearchRequest._defaults(this);
  }

  SearchRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _filters = $v.filters?.toBuilder();
      _pagination = $v.pagination?.toBuilder();
      _query = $v.query;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SearchRequest other) {
    _$v = other as _$SearchRequest;
  }

  @override
  void update(void Function(SearchRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SearchRequest build() => _build();

  _$SearchRequest _build() {
    _$SearchRequest _$result;
    try {
      _$result =
          _$v ??
          _$SearchRequest._(
            filters: _filters?.build(),
            pagination: _pagination?.build(),
            query: query,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'filters';
        _filters?.build();
        _$failedField = 'pagination';
        _pagination?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'SearchRequest',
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
