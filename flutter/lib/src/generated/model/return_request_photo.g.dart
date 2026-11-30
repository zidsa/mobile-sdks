// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'return_request_photo.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ReturnRequestPhoto extends ReturnRequestPhoto {
  @override
  final String path;
  @override
  final String url;

  factory _$ReturnRequestPhoto([
    void Function(ReturnRequestPhotoBuilder)? updates,
  ]) => (ReturnRequestPhotoBuilder()..update(updates))._build();

  _$ReturnRequestPhoto._({required this.path, required this.url}) : super._();
  @override
  ReturnRequestPhoto rebuild(
    void Function(ReturnRequestPhotoBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ReturnRequestPhotoBuilder toBuilder() =>
      ReturnRequestPhotoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ReturnRequestPhoto &&
        path == other.path &&
        url == other.url;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, path.hashCode);
    _$hash = $jc(_$hash, url.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ReturnRequestPhoto')
          ..add('path', path)
          ..add('url', url))
        .toString();
  }
}

class ReturnRequestPhotoBuilder
    implements Builder<ReturnRequestPhoto, ReturnRequestPhotoBuilder> {
  _$ReturnRequestPhoto? _$v;

  String? _path;
  String? get path => _$this._path;
  set path(String? path) => _$this._path = path;

  String? _url;
  String? get url => _$this._url;
  set url(String? url) => _$this._url = url;

  ReturnRequestPhotoBuilder() {
    ReturnRequestPhoto._defaults(this);
  }

  ReturnRequestPhotoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _path = $v.path;
      _url = $v.url;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ReturnRequestPhoto other) {
    _$v = other as _$ReturnRequestPhoto;
  }

  @override
  void update(void Function(ReturnRequestPhotoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ReturnRequestPhoto build() => _build();

  _$ReturnRequestPhoto _build() {
    final _$result =
        _$v ??
        _$ReturnRequestPhoto._(
          path: BuiltValueNullFieldError.checkNotNull(
            path,
            r'ReturnRequestPhoto',
            'path',
          ),
          url: BuiltValueNullFieldError.checkNotNull(
            url,
            r'ReturnRequestPhoto',
            'url',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
