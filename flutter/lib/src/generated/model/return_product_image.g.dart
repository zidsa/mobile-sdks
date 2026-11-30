// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'return_product_image.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ReturnProductImage extends ReturnProductImage {
  @override
  final String fullSize;
  @override
  final String large;
  @override
  final String medium;
  @override
  final String small;
  @override
  final String thumbnail;

  factory _$ReturnProductImage([
    void Function(ReturnProductImageBuilder)? updates,
  ]) => (ReturnProductImageBuilder()..update(updates))._build();

  _$ReturnProductImage._({
    required this.fullSize,
    required this.large,
    required this.medium,
    required this.small,
    required this.thumbnail,
  }) : super._();
  @override
  ReturnProductImage rebuild(
    void Function(ReturnProductImageBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ReturnProductImageBuilder toBuilder() =>
      ReturnProductImageBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ReturnProductImage &&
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
    return (newBuiltValueToStringHelper(r'ReturnProductImage')
          ..add('fullSize', fullSize)
          ..add('large', large)
          ..add('medium', medium)
          ..add('small', small)
          ..add('thumbnail', thumbnail))
        .toString();
  }
}

class ReturnProductImageBuilder
    implements Builder<ReturnProductImage, ReturnProductImageBuilder> {
  _$ReturnProductImage? _$v;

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

  ReturnProductImageBuilder() {
    ReturnProductImage._defaults(this);
  }

  ReturnProductImageBuilder get _$this {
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
  void replace(ReturnProductImage other) {
    _$v = other as _$ReturnProductImage;
  }

  @override
  void update(void Function(ReturnProductImageBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ReturnProductImage build() => _build();

  _$ReturnProductImage _build() {
    final _$result =
        _$v ??
        _$ReturnProductImage._(
          fullSize: BuiltValueNullFieldError.checkNotNull(
            fullSize,
            r'ReturnProductImage',
            'fullSize',
          ),
          large: BuiltValueNullFieldError.checkNotNull(
            large,
            r'ReturnProductImage',
            'large',
          ),
          medium: BuiltValueNullFieldError.checkNotNull(
            medium,
            r'ReturnProductImage',
            'medium',
          ),
          small: BuiltValueNullFieldError.checkNotNull(
            small,
            r'ReturnProductImage',
            'small',
          ),
          thumbnail: BuiltValueNullFieldError.checkNotNull(
            thumbnail,
            r'ReturnProductImage',
            'thumbnail',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
