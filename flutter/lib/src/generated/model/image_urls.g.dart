// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'image_urls.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ImageURLs extends ImageURLs {
  @override
  final String? fullSize;
  @override
  final String? large;
  @override
  final String? medium;
  @override
  final String? small;
  @override
  final String? thumbnail;

  factory _$ImageURLs([void Function(ImageURLsBuilder)? updates]) =>
      (ImageURLsBuilder()..update(updates))._build();

  _$ImageURLs._({
    this.fullSize,
    this.large,
    this.medium,
    this.small,
    this.thumbnail,
  }) : super._();
  @override
  ImageURLs rebuild(void Function(ImageURLsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ImageURLsBuilder toBuilder() => ImageURLsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ImageURLs &&
        fullSize == other.fullSize &&
        large == other.large &&
        medium == other.medium &&
        small == other.small &&
        thumbnail == other.thumbnail;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, fullSize.hashCode);
    _$hash = $jc(_$hash, large.hashCode);
    _$hash = $jc(_$hash, medium.hashCode);
    _$hash = $jc(_$hash, small.hashCode);
    _$hash = $jc(_$hash, thumbnail.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ImageURLs')
          ..add('fullSize', fullSize)
          ..add('large', large)
          ..add('medium', medium)
          ..add('small', small)
          ..add('thumbnail', thumbnail))
        .toString();
  }
}

class ImageURLsBuilder implements Builder<ImageURLs, ImageURLsBuilder> {
  _$ImageURLs? _$v;

  String? _fullSize;
  String? get fullSize => _$this._fullSize;
  set fullSize(String? fullSize) => _$this._fullSize = fullSize;

  String? _large;
  String? get large => _$this._large;
  set large(String? large) => _$this._large = large;

  String? _medium;
  String? get medium => _$this._medium;
  set medium(String? medium) => _$this._medium = medium;

  String? _small;
  String? get small => _$this._small;
  set small(String? small) => _$this._small = small;

  String? _thumbnail;
  String? get thumbnail => _$this._thumbnail;
  set thumbnail(String? thumbnail) => _$this._thumbnail = thumbnail;

  ImageURLsBuilder() {
    ImageURLs._defaults(this);
  }

  ImageURLsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _fullSize = $v.fullSize;
      _large = $v.large;
      _medium = $v.medium;
      _small = $v.small;
      _thumbnail = $v.thumbnail;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ImageURLs other) {
    _$v = other as _$ImageURLs;
  }

  @override
  void update(void Function(ImageURLsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ImageURLs build() => _build();

  _$ImageURLs _build() {
    final _$result =
        _$v ??
        _$ImageURLs._(
          fullSize: fullSize,
          large: large,
          medium: medium,
          small: small,
          thumbnail: thumbnail,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
