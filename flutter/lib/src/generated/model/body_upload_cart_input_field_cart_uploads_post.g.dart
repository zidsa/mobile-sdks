// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'body_upload_cart_input_field_cart_uploads_post.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const BodyUploadCartInputFieldCartUploadsPostFileTypeEnum
_$bodyUploadCartInputFieldCartUploadsPostFileTypeEnum_image =
    const BodyUploadCartInputFieldCartUploadsPostFileTypeEnum._('image');
const BodyUploadCartInputFieldCartUploadsPostFileTypeEnum
_$bodyUploadCartInputFieldCartUploadsPostFileTypeEnum_file =
    const BodyUploadCartInputFieldCartUploadsPostFileTypeEnum._('file');

BodyUploadCartInputFieldCartUploadsPostFileTypeEnum
_$bodyUploadCartInputFieldCartUploadsPostFileTypeEnumValueOf(String name) {
  switch (name) {
    case 'image':
      return _$bodyUploadCartInputFieldCartUploadsPostFileTypeEnum_image;
    case 'file':
      return _$bodyUploadCartInputFieldCartUploadsPostFileTypeEnum_file;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<BodyUploadCartInputFieldCartUploadsPostFileTypeEnum>
_$bodyUploadCartInputFieldCartUploadsPostFileTypeEnumValues =
    BuiltSet<BodyUploadCartInputFieldCartUploadsPostFileTypeEnum>(
      const <BodyUploadCartInputFieldCartUploadsPostFileTypeEnum>[
        _$bodyUploadCartInputFieldCartUploadsPostFileTypeEnum_image,
        _$bodyUploadCartInputFieldCartUploadsPostFileTypeEnum_file,
      ],
    );

Serializer<BodyUploadCartInputFieldCartUploadsPostFileTypeEnum>
_$bodyUploadCartInputFieldCartUploadsPostFileTypeEnumSerializer =
    _$BodyUploadCartInputFieldCartUploadsPostFileTypeEnumSerializer();

class _$BodyUploadCartInputFieldCartUploadsPostFileTypeEnumSerializer
    implements
        PrimitiveSerializer<
          BodyUploadCartInputFieldCartUploadsPostFileTypeEnum
        > {
  static const Map<String, Object> _toWire = const <String, Object>{
    'image': 'image',
    'file': 'file',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'image': 'image',
    'file': 'file',
  };

  @override
  final Iterable<Type> types = const <Type>[
    BodyUploadCartInputFieldCartUploadsPostFileTypeEnum,
  ];
  @override
  final String wireName = 'BodyUploadCartInputFieldCartUploadsPostFileTypeEnum';

  @override
  Object serialize(
    Serializers serializers,
    BodyUploadCartInputFieldCartUploadsPostFileTypeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  BodyUploadCartInputFieldCartUploadsPostFileTypeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => BodyUploadCartInputFieldCartUploadsPostFileTypeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$BodyUploadCartInputFieldCartUploadsPost
    extends BodyUploadCartInputFieldCartUploadsPost {
  @override
  final BodyUploadCartInputFieldCartUploadsPostFileTypeEnum? fileType;
  @override
  final String upload;

  factory _$BodyUploadCartInputFieldCartUploadsPost([
    void Function(BodyUploadCartInputFieldCartUploadsPostBuilder)? updates,
  ]) => (BodyUploadCartInputFieldCartUploadsPostBuilder()..update(updates))
      ._build();

  _$BodyUploadCartInputFieldCartUploadsPost._({
    this.fileType,
    required this.upload,
  }) : super._();
  @override
  BodyUploadCartInputFieldCartUploadsPost rebuild(
    void Function(BodyUploadCartInputFieldCartUploadsPostBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  BodyUploadCartInputFieldCartUploadsPostBuilder toBuilder() =>
      BodyUploadCartInputFieldCartUploadsPostBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BodyUploadCartInputFieldCartUploadsPost &&
        fileType == other.fileType &&
        upload == other.upload;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, fileType.hashCode);
    _$hash = $jc(_$hash, upload.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'BodyUploadCartInputFieldCartUploadsPost',
          )
          ..add('fileType', fileType)
          ..add('upload', upload))
        .toString();
  }
}

class BodyUploadCartInputFieldCartUploadsPostBuilder
    implements
        Builder<
          BodyUploadCartInputFieldCartUploadsPost,
          BodyUploadCartInputFieldCartUploadsPostBuilder
        > {
  _$BodyUploadCartInputFieldCartUploadsPost? _$v;

  BodyUploadCartInputFieldCartUploadsPostFileTypeEnum? _fileType;
  BodyUploadCartInputFieldCartUploadsPostFileTypeEnum? get fileType =>
      _$this._fileType;
  set fileType(BodyUploadCartInputFieldCartUploadsPostFileTypeEnum? fileType) =>
      _$this._fileType = fileType;

  String? _upload;
  String? get upload => _$this._upload;
  set upload(String? upload) => _$this._upload = upload;

  BodyUploadCartInputFieldCartUploadsPostBuilder() {
    BodyUploadCartInputFieldCartUploadsPost._defaults(this);
  }

  BodyUploadCartInputFieldCartUploadsPostBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _fileType = $v.fileType;
      _upload = $v.upload;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BodyUploadCartInputFieldCartUploadsPost other) {
    _$v = other as _$BodyUploadCartInputFieldCartUploadsPost;
  }

  @override
  void update(
    void Function(BodyUploadCartInputFieldCartUploadsPostBuilder)? updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  BodyUploadCartInputFieldCartUploadsPost build() => _build();

  _$BodyUploadCartInputFieldCartUploadsPost _build() {
    final _$result =
        _$v ??
        _$BodyUploadCartInputFieldCartUploadsPost._(
          fileType: fileType,
          upload: BuiltValueNullFieldError.checkNotNull(
            upload,
            r'BodyUploadCartInputFieldCartUploadsPost',
            'upload',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
