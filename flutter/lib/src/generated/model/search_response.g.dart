// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SearchResponse extends SearchResponse {
  @override
  final SearchPagination pagination;
  @override
  final BuiltList<UcpModelsCatalogProduct> products;
  @override
  final ResponseMetadata ucp;

  factory _$SearchResponse([void Function(SearchResponseBuilder)? updates]) =>
      (SearchResponseBuilder()..update(updates))._build();

  _$SearchResponse._({
    required this.pagination,
    required this.products,
    required this.ucp,
  }) : super._();
  @override
  SearchResponse rebuild(void Function(SearchResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SearchResponseBuilder toBuilder() => SearchResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SearchResponse &&
        pagination == other.pagination &&
        products == other.products &&
        ucp == other.ucp;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, pagination.hashCode);
    _$hash = $jc(_$hash, products.hashCode);
    _$hash = $jc(_$hash, ucp.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SearchResponse')
          ..add('pagination', pagination)
          ..add('products', products)
          ..add('ucp', ucp))
        .toString();
  }
}

class SearchResponseBuilder
    implements Builder<SearchResponse, SearchResponseBuilder> {
  _$SearchResponse? _$v;

  SearchPaginationBuilder? _pagination;
  SearchPaginationBuilder get pagination =>
      _$this._pagination ??= SearchPaginationBuilder();
  set pagination(SearchPaginationBuilder? pagination) =>
      _$this._pagination = pagination;

  ListBuilder<UcpModelsCatalogProduct>? _products;
  ListBuilder<UcpModelsCatalogProduct> get products =>
      _$this._products ??= ListBuilder<UcpModelsCatalogProduct>();
  set products(ListBuilder<UcpModelsCatalogProduct>? products) =>
      _$this._products = products;

  ResponseMetadataBuilder? _ucp;
  ResponseMetadataBuilder get ucp => _$this._ucp ??= ResponseMetadataBuilder();
  set ucp(ResponseMetadataBuilder? ucp) => _$this._ucp = ucp;

  SearchResponseBuilder() {
    SearchResponse._defaults(this);
  }

  SearchResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _pagination = $v.pagination.toBuilder();
      _products = $v.products.toBuilder();
      _ucp = $v.ucp.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SearchResponse other) {
    _$v = other as _$SearchResponse;
  }

  @override
  void update(void Function(SearchResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SearchResponse build() => _build();

  _$SearchResponse _build() {
    _$SearchResponse _$result;
    try {
      _$result =
          _$v ??
          _$SearchResponse._(
            pagination: pagination.build(),
            products: products.build(),
            ucp: ucp.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'pagination';
        pagination.build();
        _$failedField = 'products';
        products.build();
        _$failedField = 'ucp';
        ucp.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'SearchResponse',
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
