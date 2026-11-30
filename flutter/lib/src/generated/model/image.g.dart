// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'image.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Image extends Image {
  @override
  final String id;
  @override
  final String origin;
  @override
  final BuiltMap<String, String> thumbs;

  factory _$Image([void Function(ImageBuilder)? updates]) =>
      (ImageBuilder()..update(updates))._build();

  _$Image._({required this.id, required this.origin, required this.thumbs})
    : super._();
  @override
  Image rebuild(void Function(ImageBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ImageBuilder toBuilder() => ImageBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Image &&
        id == other.id &&
        origin == other.origin &&
        thumbs == other.thumbs;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, origin.hashCode);
    _$hash = $jc(_$hash, thumbs.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Image')
          ..add('id', id)
          ..add('origin', origin)
          ..add('thumbs', thumbs))
        .toString();
  }
}

class ImageBuilder implements Builder<Image, ImageBuilder> {
  _$Image? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _origin;
  String? get origin => _$this._origin;
  set origin(String? origin) => _$this._origin = origin;

  MapBuilder<String, String>? _thumbs;
  MapBuilder<String, String> get thumbs =>
      _$this._thumbs ??= MapBuilder<String, String>();
  set thumbs(MapBuilder<String, String>? thumbs) => _$this._thumbs = thumbs;

  ImageBuilder() {
    Image._defaults(this);
  }

  ImageBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _origin = $v.origin;
      _thumbs = $v.thumbs.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Image other) {
    _$v = other as _$Image;
  }

  @override
  void update(void Function(ImageBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Image build() => _build();

  _$Image _build() {
    _$Image _$result;
    try {
      _$result =
          _$v ??
          _$Image._(
            id: BuiltValueNullFieldError.checkNotNull(id, r'Image', 'id'),
            origin: BuiltValueNullFieldError.checkNotNull(
              origin,
              r'Image',
              'origin',
            ),
            thumbs: thumbs.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'thumbs';
        thumbs.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(r'Image', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
