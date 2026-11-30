// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_filters.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SearchFilters extends SearchFilters {
  @override
  final BuiltList<String>? categories;
  @override
  final PriceFilter? price;

  factory _$SearchFilters([void Function(SearchFiltersBuilder)? updates]) =>
      (SearchFiltersBuilder()..update(updates))._build();

  _$SearchFilters._({this.categories, this.price}) : super._();
  @override
  SearchFilters rebuild(void Function(SearchFiltersBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SearchFiltersBuilder toBuilder() => SearchFiltersBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SearchFilters &&
        categories == other.categories &&
        price == other.price;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, categories.hashCode);
    _$hash = $jc(_$hash, price.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SearchFilters')
          ..add('categories', categories)
          ..add('price', price))
        .toString();
  }
}

class SearchFiltersBuilder
    implements Builder<SearchFilters, SearchFiltersBuilder> {
  _$SearchFilters? _$v;

  ListBuilder<String>? _categories;
  ListBuilder<String> get categories =>
      _$this._categories ??= ListBuilder<String>();
  set categories(ListBuilder<String>? categories) =>
      _$this._categories = categories;

  PriceFilterBuilder? _price;
  PriceFilterBuilder get price => _$this._price ??= PriceFilterBuilder();
  set price(PriceFilterBuilder? price) => _$this._price = price;

  SearchFiltersBuilder() {
    SearchFilters._defaults(this);
  }

  SearchFiltersBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _categories = $v.categories?.toBuilder();
      _price = $v.price?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SearchFilters other) {
    _$v = other as _$SearchFilters;
  }

  @override
  void update(void Function(SearchFiltersBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SearchFilters build() => _build();

  _$SearchFilters _build() {
    _$SearchFilters _$result;
    try {
      _$result =
          _$v ??
          _$SearchFilters._(
            categories: _categories?.build(),
            price: _price?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'categories';
        _categories?.build();
        _$failedField = 'price';
        _price?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'SearchFilters',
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
