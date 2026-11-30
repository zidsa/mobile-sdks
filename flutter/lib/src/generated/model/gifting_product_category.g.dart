// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gifting_product_category.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$GiftingProductCategory extends GiftingProductCategory {
  @override
  final String id;
  @override
  final JsonObject? name;

  factory _$GiftingProductCategory([
    void Function(GiftingProductCategoryBuilder)? updates,
  ]) => (GiftingProductCategoryBuilder()..update(updates))._build();

  _$GiftingProductCategory._({required this.id, this.name}) : super._();
  @override
  GiftingProductCategory rebuild(
    void Function(GiftingProductCategoryBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  GiftingProductCategoryBuilder toBuilder() =>
      GiftingProductCategoryBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GiftingProductCategory &&
        id == other.id &&
        name == other.name;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GiftingProductCategory')
          ..add('id', id)
          ..add('name', name))
        .toString();
  }
}

class GiftingProductCategoryBuilder
    implements Builder<GiftingProductCategory, GiftingProductCategoryBuilder> {
  _$GiftingProductCategory? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  JsonObject? _name;
  JsonObject? get name => _$this._name;
  set name(JsonObject? name) => _$this._name = name;

  GiftingProductCategoryBuilder() {
    GiftingProductCategory._defaults(this);
  }

  GiftingProductCategoryBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GiftingProductCategory other) {
    _$v = other as _$GiftingProductCategory;
  }

  @override
  void update(void Function(GiftingProductCategoryBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GiftingProductCategory build() => _build();

  _$GiftingProductCategory _build() {
    final _$result =
        _$v ??
        _$GiftingProductCategory._(
          id: BuiltValueNullFieldError.checkNotNull(
            id,
            r'GiftingProductCategory',
            'id',
          ),
          name: name,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
