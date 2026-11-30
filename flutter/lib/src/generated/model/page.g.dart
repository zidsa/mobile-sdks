// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'page.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Page extends Page {
  @override
  final JsonObject? content;
  @override
  final int? id;
  @override
  final BuiltList<BuiltMap<String, JsonObject?>>? metafields;
  @override
  final int? priority;
  @override
  final SEO? seo;
  @override
  final String? slug;
  @override
  final String title;
  @override
  final String? updatedAt;

  factory _$Page([void Function(PageBuilder)? updates]) =>
      (PageBuilder()..update(updates))._build();

  _$Page._({
    this.content,
    this.id,
    this.metafields,
    this.priority,
    this.seo,
    this.slug,
    required this.title,
    this.updatedAt,
  }) : super._();
  @override
  Page rebuild(void Function(PageBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PageBuilder toBuilder() => PageBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Page &&
        content == other.content &&
        id == other.id &&
        metafields == other.metafields &&
        priority == other.priority &&
        seo == other.seo &&
        slug == other.slug &&
        title == other.title &&
        updatedAt == other.updatedAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, content.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, metafields.hashCode);
    _$hash = $jc(_$hash, priority.hashCode);
    _$hash = $jc(_$hash, seo.hashCode);
    _$hash = $jc(_$hash, slug.hashCode);
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Page')
          ..add('content', content)
          ..add('id', id)
          ..add('metafields', metafields)
          ..add('priority', priority)
          ..add('seo', seo)
          ..add('slug', slug)
          ..add('title', title)
          ..add('updatedAt', updatedAt))
        .toString();
  }
}

class PageBuilder implements Builder<Page, PageBuilder> {
  _$Page? _$v;

  JsonObject? _content;
  JsonObject? get content => _$this._content;
  set content(JsonObject? content) => _$this._content = content;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  ListBuilder<BuiltMap<String, JsonObject?>>? _metafields;
  ListBuilder<BuiltMap<String, JsonObject?>> get metafields =>
      _$this._metafields ??= ListBuilder<BuiltMap<String, JsonObject?>>();
  set metafields(ListBuilder<BuiltMap<String, JsonObject?>>? metafields) =>
      _$this._metafields = metafields;

  int? _priority;
  int? get priority => _$this._priority;
  set priority(int? priority) => _$this._priority = priority;

  SEOBuilder? _seo;
  SEOBuilder get seo => _$this._seo ??= SEOBuilder();
  set seo(SEOBuilder? seo) => _$this._seo = seo;

  String? _slug;
  String? get slug => _$this._slug;
  set slug(String? slug) => _$this._slug = slug;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  String? _updatedAt;
  String? get updatedAt => _$this._updatedAt;
  set updatedAt(String? updatedAt) => _$this._updatedAt = updatedAt;

  PageBuilder() {
    Page._defaults(this);
  }

  PageBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _content = $v.content;
      _id = $v.id;
      _metafields = $v.metafields?.toBuilder();
      _priority = $v.priority;
      _seo = $v.seo?.toBuilder();
      _slug = $v.slug;
      _title = $v.title;
      _updatedAt = $v.updatedAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Page other) {
    _$v = other as _$Page;
  }

  @override
  void update(void Function(PageBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Page build() => _build();

  _$Page _build() {
    _$Page _$result;
    try {
      _$result =
          _$v ??
          _$Page._(
            content: content,
            id: id,
            metafields: _metafields?.build(),
            priority: priority,
            seo: _seo?.build(),
            slug: slug,
            title: BuiltValueNullFieldError.checkNotNull(
              title,
              r'Page',
              'title',
            ),
            updatedAt: updatedAt,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'metafields';
        _metafields?.build();

        _$failedField = 'seo';
        _seo?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(r'Page', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
