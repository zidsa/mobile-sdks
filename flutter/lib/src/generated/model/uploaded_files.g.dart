// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'uploaded_files.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$UploadedFiles extends UploadedFiles {
  @override
  final String path;
  @override
  final String temporaryUrl;
  @override
  final DateTime temporaryUrlExpiryDate;

  factory _$UploadedFiles([void Function(UploadedFilesBuilder)? updates]) =>
      (UploadedFilesBuilder()..update(updates))._build();

  _$UploadedFiles._({
    required this.path,
    required this.temporaryUrl,
    required this.temporaryUrlExpiryDate,
  }) : super._();
  @override
  UploadedFiles rebuild(void Function(UploadedFilesBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  UploadedFilesBuilder toBuilder() => UploadedFilesBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UploadedFiles &&
        path == other.path &&
        temporaryUrl == other.temporaryUrl &&
        temporaryUrlExpiryDate == other.temporaryUrlExpiryDate;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, path.hashCode);
    _$hash = $jc(_$hash, temporaryUrl.hashCode);
    _$hash = $jc(_$hash, temporaryUrlExpiryDate.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'UploadedFiles')
          ..add('path', path)
          ..add('temporaryUrl', temporaryUrl)
          ..add('temporaryUrlExpiryDate', temporaryUrlExpiryDate))
        .toString();
  }
}

class UploadedFilesBuilder
    implements Builder<UploadedFiles, UploadedFilesBuilder> {
  _$UploadedFiles? _$v;

  String? _path;
  String? get path => _$this._path;
  set path(String? path) => _$this._path = path;

  String? _temporaryUrl;
  String? get temporaryUrl => _$this._temporaryUrl;
  set temporaryUrl(String? temporaryUrl) => _$this._temporaryUrl = temporaryUrl;

  DateTime? _temporaryUrlExpiryDate;
  DateTime? get temporaryUrlExpiryDate => _$this._temporaryUrlExpiryDate;
  set temporaryUrlExpiryDate(DateTime? temporaryUrlExpiryDate) =>
      _$this._temporaryUrlExpiryDate = temporaryUrlExpiryDate;

  UploadedFilesBuilder() {
    UploadedFiles._defaults(this);
  }

  UploadedFilesBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _path = $v.path;
      _temporaryUrl = $v.temporaryUrl;
      _temporaryUrlExpiryDate = $v.temporaryUrlExpiryDate;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UploadedFiles other) {
    _$v = other as _$UploadedFiles;
  }

  @override
  void update(void Function(UploadedFilesBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UploadedFiles build() => _build();

  _$UploadedFiles _build() {
    final _$result =
        _$v ??
        _$UploadedFiles._(
          path: BuiltValueNullFieldError.checkNotNull(
            path,
            r'UploadedFiles',
            'path',
          ),
          temporaryUrl: BuiltValueNullFieldError.checkNotNull(
            temporaryUrl,
            r'UploadedFiles',
            'temporaryUrl',
          ),
          temporaryUrlExpiryDate: BuiltValueNullFieldError.checkNotNull(
            temporaryUrlExpiryDate,
            r'UploadedFiles',
            'temporaryUrlExpiryDate',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
