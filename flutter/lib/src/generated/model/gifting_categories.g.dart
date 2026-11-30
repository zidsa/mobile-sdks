// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gifting_categories.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$GiftingCategories extends GiftingCategories {
  @override
  final BuiltList<GiftingProductCategory>? categories;

  factory _$GiftingCategories([
    void Function(GiftingCategoriesBuilder)? updates,
  ]) => (GiftingCategoriesBuilder()..update(updates))._build();

  _$GiftingCategories._({this.categories}) : super._();
  @override
  GiftingCategories rebuild(void Function(GiftingCategoriesBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GiftingCategoriesBuilder toBuilder() =>
      GiftingCategoriesBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GiftingCategories && categories == other.categories;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, categories.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'GiftingCategories',
    )..add('categories', categories)).toString();
  }
}

class GiftingCategoriesBuilder
    implements Builder<GiftingCategories, GiftingCategoriesBuilder> {
  _$GiftingCategories? _$v;

  ListBuilder<GiftingProductCategory>? _categories;
  ListBuilder<GiftingProductCategory> get categories =>
      _$this._categories ??= ListBuilder<GiftingProductCategory>();
  set categories(ListBuilder<GiftingProductCategory>? categories) =>
      _$this._categories = categories;

  GiftingCategoriesBuilder() {
    GiftingCategories._defaults(this);
  }

  GiftingCategoriesBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _categories = $v.categories?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GiftingCategories other) {
    _$v = other as _$GiftingCategories;
  }

  @override
  void update(void Function(GiftingCategoriesBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GiftingCategories build() => _build();

  _$GiftingCategories _build() {
    _$GiftingCategories _$result;
    try {
      _$result = _$v ?? _$GiftingCategories._(categories: _categories?.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'categories';
        _categories?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'GiftingCategories',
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
