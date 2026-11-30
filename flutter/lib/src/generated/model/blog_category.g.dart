// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'blog_category.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BlogCategory extends BlogCategory {
  @override
  final String? description;
  @override
  final String? icon;
  @override
  final String id;
  @override
  final String? name;
  @override
  final String? slug;

  factory _$BlogCategory([void Function(BlogCategoryBuilder)? updates]) =>
      (BlogCategoryBuilder()..update(updates))._build();

  _$BlogCategory._({
    this.description,
    this.icon,
    required this.id,
    this.name,
    this.slug,
  }) : super._();
  @override
  BlogCategory rebuild(void Function(BlogCategoryBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BlogCategoryBuilder toBuilder() => BlogCategoryBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BlogCategory &&
        description == other.description &&
        icon == other.icon &&
        id == other.id &&
        name == other.name &&
        slug == other.slug;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, icon.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, slug.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BlogCategory')
          ..add('description', description)
          ..add('icon', icon)
          ..add('id', id)
          ..add('name', name)
          ..add('slug', slug))
        .toString();
  }
}

class BlogCategoryBuilder
    implements Builder<BlogCategory, BlogCategoryBuilder> {
  _$BlogCategory? _$v;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  String? _icon;
  String? get icon => _$this._icon;
  set icon(String? icon) => _$this._icon = icon;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _slug;
  String? get slug => _$this._slug;
  set slug(String? slug) => _$this._slug = slug;

  BlogCategoryBuilder() {
    BlogCategory._defaults(this);
  }

  BlogCategoryBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _description = $v.description;
      _icon = $v.icon;
      _id = $v.id;
      _name = $v.name;
      _slug = $v.slug;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BlogCategory other) {
    _$v = other as _$BlogCategory;
  }

  @override
  void update(void Function(BlogCategoryBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BlogCategory build() => _build();

  _$BlogCategory _build() {
    final _$result =
        _$v ??
        _$BlogCategory._(
          description: description,
          icon: icon,
          id: BuiltValueNullFieldError.checkNotNull(id, r'BlogCategory', 'id'),
          name: name,
          slug: slug,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
