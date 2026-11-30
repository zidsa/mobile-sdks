// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category_meta.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CategoryMeta extends CategoryMeta {
  @override
  final JsonObject? childs;
  @override
  final JsonObject? parents;

  factory _$CategoryMeta([void Function(CategoryMetaBuilder)? updates]) =>
      (CategoryMetaBuilder()..update(updates))._build();

  _$CategoryMeta._({this.childs, this.parents}) : super._();
  @override
  CategoryMeta rebuild(void Function(CategoryMetaBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CategoryMetaBuilder toBuilder() => CategoryMetaBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CategoryMeta &&
        childs == other.childs &&
        parents == other.parents;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, childs.hashCode);
    _$hash = $jc(_$hash, parents.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CategoryMeta')
          ..add('childs', childs)
          ..add('parents', parents))
        .toString();
  }
}

class CategoryMetaBuilder
    implements Builder<CategoryMeta, CategoryMetaBuilder> {
  _$CategoryMeta? _$v;

  JsonObject? _childs;
  JsonObject? get childs => _$this._childs;
  set childs(JsonObject? childs) => _$this._childs = childs;

  JsonObject? _parents;
  JsonObject? get parents => _$this._parents;
  set parents(JsonObject? parents) => _$this._parents = parents;

  CategoryMetaBuilder() {
    CategoryMeta._defaults(this);
  }

  CategoryMetaBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _childs = $v.childs;
      _parents = $v.parents;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CategoryMeta other) {
    _$v = other as _$CategoryMeta;
  }

  @override
  void update(void Function(CategoryMetaBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CategoryMeta build() => _build();

  _$CategoryMeta _build() {
    final _$result = _$v ?? _$CategoryMeta._(childs: childs, parents: parents);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
