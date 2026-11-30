// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'blog_category_short.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BlogCategoryShort extends BlogCategoryShort {
  @override
  final String? description;
  @override
  final String? icon;
  @override
  final String id;
  @override
  final String name;
  @override
  final String slug;

  factory _$BlogCategoryShort([
    void Function(BlogCategoryShortBuilder)? updates,
  ]) => (BlogCategoryShortBuilder()..update(updates))._build();

  _$BlogCategoryShort._({
    this.description,
    this.icon,
    required this.id,
    required this.name,
    required this.slug,
  }) : super._();
  @override
  BlogCategoryShort rebuild(void Function(BlogCategoryShortBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BlogCategoryShortBuilder toBuilder() =>
      BlogCategoryShortBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BlogCategoryShort &&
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
    return (newBuiltValueToStringHelper(r'BlogCategoryShort')
          ..add('description', description)
          ..add('icon', icon)
          ..add('id', id)
          ..add('name', name)
          ..add('slug', slug))
        .toString();
  }
}

class BlogCategoryShortBuilder
    implements Builder<BlogCategoryShort, BlogCategoryShortBuilder> {
  _$BlogCategoryShort? _$v;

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

  BlogCategoryShortBuilder() {
    BlogCategoryShort._defaults(this);
  }

  BlogCategoryShortBuilder get _$this {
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
  void replace(BlogCategoryShort other) {
    _$v = other as _$BlogCategoryShort;
  }

  @override
  void update(void Function(BlogCategoryShortBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BlogCategoryShort build() => _build();

  _$BlogCategoryShort _build() {
    final _$result =
        _$v ??
        _$BlogCategoryShort._(
          description: description,
          icon: icon,
          id: BuiltValueNullFieldError.checkNotNull(
            id,
            r'BlogCategoryShort',
            'id',
          ),
          name: BuiltValueNullFieldError.checkNotNull(
            name,
            r'BlogCategoryShort',
            'name',
          ),
          slug: BuiltValueNullFieldError.checkNotNull(
            slug,
            r'BlogCategoryShort',
            'slug',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
