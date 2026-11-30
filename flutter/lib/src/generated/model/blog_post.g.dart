// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'blog_post.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BlogPost extends BlogPost {
  @override
  final BlogCategoryShort? category;
  @override
  final String? content;
  @override
  final BlogPostMedia? cover;
  @override
  final String id;
  @override
  final String? publishedAt;
  @override
  final BuiltList<String>? recommendedProductIds;
  @override
  final BuiltList<BlogPost>? relatedPosts;
  @override
  final SEO? seo;
  @override
  final String? slug;
  @override
  final String? snippet;
  @override
  final BuiltList<BlogTag>? tags;
  @override
  final String? title;

  factory _$BlogPost([void Function(BlogPostBuilder)? updates]) =>
      (BlogPostBuilder()..update(updates))._build();

  _$BlogPost._({
    this.category,
    this.content,
    this.cover,
    required this.id,
    this.publishedAt,
    this.recommendedProductIds,
    this.relatedPosts,
    this.seo,
    this.slug,
    this.snippet,
    this.tags,
    this.title,
  }) : super._();
  @override
  BlogPost rebuild(void Function(BlogPostBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BlogPostBuilder toBuilder() => BlogPostBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BlogPost &&
        category == other.category &&
        content == other.content &&
        cover == other.cover &&
        id == other.id &&
        publishedAt == other.publishedAt &&
        recommendedProductIds == other.recommendedProductIds &&
        relatedPosts == other.relatedPosts &&
        seo == other.seo &&
        slug == other.slug &&
        snippet == other.snippet &&
        tags == other.tags &&
        title == other.title;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, category.hashCode);
    _$hash = $jc(_$hash, content.hashCode);
    _$hash = $jc(_$hash, cover.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, publishedAt.hashCode);
    _$hash = $jc(_$hash, recommendedProductIds.hashCode);
    _$hash = $jc(_$hash, relatedPosts.hashCode);
    _$hash = $jc(_$hash, seo.hashCode);
    _$hash = $jc(_$hash, slug.hashCode);
    _$hash = $jc(_$hash, snippet.hashCode);
    _$hash = $jc(_$hash, tags.hashCode);
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BlogPost')
          ..add('category', category)
          ..add('content', content)
          ..add('cover', cover)
          ..add('id', id)
          ..add('publishedAt', publishedAt)
          ..add('recommendedProductIds', recommendedProductIds)
          ..add('relatedPosts', relatedPosts)
          ..add('seo', seo)
          ..add('slug', slug)
          ..add('snippet', snippet)
          ..add('tags', tags)
          ..add('title', title))
        .toString();
  }
}

class BlogPostBuilder implements Builder<BlogPost, BlogPostBuilder> {
  _$BlogPost? _$v;

  BlogCategoryShortBuilder? _category;
  BlogCategoryShortBuilder get category =>
      _$this._category ??= BlogCategoryShortBuilder();
  set category(BlogCategoryShortBuilder? category) =>
      _$this._category = category;

  String? _content;
  String? get content => _$this._content;
  set content(String? content) => _$this._content = content;

  BlogPostMediaBuilder? _cover;
  BlogPostMediaBuilder get cover => _$this._cover ??= BlogPostMediaBuilder();
  set cover(BlogPostMediaBuilder? cover) => _$this._cover = cover;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _publishedAt;
  String? get publishedAt => _$this._publishedAt;
  set publishedAt(String? publishedAt) => _$this._publishedAt = publishedAt;

  ListBuilder<String>? _recommendedProductIds;
  ListBuilder<String> get recommendedProductIds =>
      _$this._recommendedProductIds ??= ListBuilder<String>();
  set recommendedProductIds(ListBuilder<String>? recommendedProductIds) =>
      _$this._recommendedProductIds = recommendedProductIds;

  ListBuilder<BlogPost>? _relatedPosts;
  ListBuilder<BlogPost> get relatedPosts =>
      _$this._relatedPosts ??= ListBuilder<BlogPost>();
  set relatedPosts(ListBuilder<BlogPost>? relatedPosts) =>
      _$this._relatedPosts = relatedPosts;

  SEOBuilder? _seo;
  SEOBuilder get seo => _$this._seo ??= SEOBuilder();
  set seo(SEOBuilder? seo) => _$this._seo = seo;

  String? _slug;
  String? get slug => _$this._slug;
  set slug(String? slug) => _$this._slug = slug;

  String? _snippet;
  String? get snippet => _$this._snippet;
  set snippet(String? snippet) => _$this._snippet = snippet;

  ListBuilder<BlogTag>? _tags;
  ListBuilder<BlogTag> get tags => _$this._tags ??= ListBuilder<BlogTag>();
  set tags(ListBuilder<BlogTag>? tags) => _$this._tags = tags;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  BlogPostBuilder() {
    BlogPost._defaults(this);
  }

  BlogPostBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _category = $v.category?.toBuilder();
      _content = $v.content;
      _cover = $v.cover?.toBuilder();
      _id = $v.id;
      _publishedAt = $v.publishedAt;
      _recommendedProductIds = $v.recommendedProductIds?.toBuilder();
      _relatedPosts = $v.relatedPosts?.toBuilder();
      _seo = $v.seo?.toBuilder();
      _slug = $v.slug;
      _snippet = $v.snippet;
      _tags = $v.tags?.toBuilder();
      _title = $v.title;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BlogPost other) {
    _$v = other as _$BlogPost;
  }

  @override
  void update(void Function(BlogPostBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BlogPost build() => _build();

  _$BlogPost _build() {
    _$BlogPost _$result;
    try {
      _$result =
          _$v ??
          _$BlogPost._(
            category: _category?.build(),
            content: content,
            cover: _cover?.build(),
            id: BuiltValueNullFieldError.checkNotNull(id, r'BlogPost', 'id'),
            publishedAt: publishedAt,
            recommendedProductIds: _recommendedProductIds?.build(),
            relatedPosts: _relatedPosts?.build(),
            seo: _seo?.build(),
            slug: slug,
            snippet: snippet,
            tags: _tags?.build(),
            title: title,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'category';
        _category?.build();

        _$failedField = 'cover';
        _cover?.build();

        _$failedField = 'recommendedProductIds';
        _recommendedProductIds?.build();
        _$failedField = 'relatedPosts';
        _relatedPosts?.build();
        _$failedField = 'seo';
        _seo?.build();

        _$failedField = 'tags';
        _tags?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'BlogPost',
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
