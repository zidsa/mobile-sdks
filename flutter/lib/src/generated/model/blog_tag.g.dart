// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'blog_tag.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BlogTag extends BlogTag {
  @override
  final String id;
  @override
  final String? name;
  @override
  final String? slug;

  factory _$BlogTag([void Function(BlogTagBuilder)? updates]) =>
      (BlogTagBuilder()..update(updates))._build();

  _$BlogTag._({required this.id, this.name, this.slug}) : super._();
  @override
  BlogTag rebuild(void Function(BlogTagBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BlogTagBuilder toBuilder() => BlogTagBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BlogTag &&
        id == other.id &&
        name == other.name &&
        slug == other.slug;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, slug.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BlogTag')
          ..add('id', id)
          ..add('name', name)
          ..add('slug', slug))
        .toString();
  }
}

class BlogTagBuilder implements Builder<BlogTag, BlogTagBuilder> {
  _$BlogTag? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _slug;
  String? get slug => _$this._slug;
  set slug(String? slug) => _$this._slug = slug;

  BlogTagBuilder() {
    BlogTag._defaults(this);
  }

  BlogTagBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _slug = $v.slug;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BlogTag other) {
    _$v = other as _$BlogTag;
  }

  @override
  void update(void Function(BlogTagBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BlogTag build() => _build();

  _$BlogTag _build() {
    final _$result =
        _$v ??
        _$BlogTag._(
          id: BuiltValueNullFieldError.checkNotNull(id, r'BlogTag', 'id'),
          name: name,
          slug: slug,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
