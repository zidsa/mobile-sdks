// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'blog_post_media.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BlogPostMedia extends BlogPostMedia {
  @override
  final String? altText;
  @override
  final int? displayOrder;
  @override
  final String? file;
  @override
  final String id;
  @override
  final ImageURLs? image;
  @override
  final String kind;
  @override
  final String postId;
  @override
  final String type;

  factory _$BlogPostMedia([void Function(BlogPostMediaBuilder)? updates]) =>
      (BlogPostMediaBuilder()..update(updates))._build();

  _$BlogPostMedia._({
    this.altText,
    this.displayOrder,
    this.file,
    required this.id,
    this.image,
    required this.kind,
    required this.postId,
    required this.type,
  }) : super._();
  @override
  BlogPostMedia rebuild(void Function(BlogPostMediaBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BlogPostMediaBuilder toBuilder() => BlogPostMediaBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BlogPostMedia &&
        altText == other.altText &&
        displayOrder == other.displayOrder &&
        file == other.file &&
        id == other.id &&
        image == other.image &&
        kind == other.kind &&
        postId == other.postId &&
        type == other.type;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, altText.hashCode);
    _$hash = $jc(_$hash, displayOrder.hashCode);
    _$hash = $jc(_$hash, file.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, image.hashCode);
    _$hash = $jc(_$hash, kind.hashCode);
    _$hash = $jc(_$hash, postId.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BlogPostMedia')
          ..add('altText', altText)
          ..add('displayOrder', displayOrder)
          ..add('file', file)
          ..add('id', id)
          ..add('image', image)
          ..add('kind', kind)
          ..add('postId', postId)
          ..add('type', type))
        .toString();
  }
}

class BlogPostMediaBuilder
    implements Builder<BlogPostMedia, BlogPostMediaBuilder> {
  _$BlogPostMedia? _$v;

  String? _altText;
  String? get altText => _$this._altText;
  set altText(String? altText) => _$this._altText = altText;

  int? _displayOrder;
  int? get displayOrder => _$this._displayOrder;
  set displayOrder(int? displayOrder) => _$this._displayOrder = displayOrder;

  String? _file;
  String? get file => _$this._file;
  set file(String? file) => _$this._file = file;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  ImageURLsBuilder? _image;
  ImageURLsBuilder get image => _$this._image ??= ImageURLsBuilder();
  set image(ImageURLsBuilder? image) => _$this._image = image;

  String? _kind;
  String? get kind => _$this._kind;
  set kind(String? kind) => _$this._kind = kind;

  String? _postId;
  String? get postId => _$this._postId;
  set postId(String? postId) => _$this._postId = postId;

  String? _type;
  String? get type => _$this._type;
  set type(String? type) => _$this._type = type;

  BlogPostMediaBuilder() {
    BlogPostMedia._defaults(this);
  }

  BlogPostMediaBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _altText = $v.altText;
      _displayOrder = $v.displayOrder;
      _file = $v.file;
      _id = $v.id;
      _image = $v.image?.toBuilder();
      _kind = $v.kind;
      _postId = $v.postId;
      _type = $v.type;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BlogPostMedia other) {
    _$v = other as _$BlogPostMedia;
  }

  @override
  void update(void Function(BlogPostMediaBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BlogPostMedia build() => _build();

  _$BlogPostMedia _build() {
    _$BlogPostMedia _$result;
    try {
      _$result =
          _$v ??
          _$BlogPostMedia._(
            altText: altText,
            displayOrder: displayOrder,
            file: file,
            id: BuiltValueNullFieldError.checkNotNull(
              id,
              r'BlogPostMedia',
              'id',
            ),
            image: _image?.build(),
            kind: BuiltValueNullFieldError.checkNotNull(
              kind,
              r'BlogPostMedia',
              'kind',
            ),
            postId: BuiltValueNullFieldError.checkNotNull(
              postId,
              r'BlogPostMedia',
              'postId',
            ),
            type: BuiltValueNullFieldError.checkNotNull(
              type,
              r'BlogPostMedia',
              'type',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'image';
        _image?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'BlogPostMedia',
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
