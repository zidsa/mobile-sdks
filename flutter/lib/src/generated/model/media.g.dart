// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'media.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const MediaTypeEnum _$mediaTypeEnum_image = const MediaTypeEnum._('image');

MediaTypeEnum _$mediaTypeEnumValueOf(String name) {
  switch (name) {
    case 'image':
      return _$mediaTypeEnum_image;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<MediaTypeEnum> _$mediaTypeEnumValues = BuiltSet<MediaTypeEnum>(
  const <MediaTypeEnum>[_$mediaTypeEnum_image],
);

Serializer<MediaTypeEnum> _$mediaTypeEnumSerializer =
    _$MediaTypeEnumSerializer();

class _$MediaTypeEnumSerializer implements PrimitiveSerializer<MediaTypeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'image': 'image',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'image': 'image',
  };

  @override
  final Iterable<Type> types = const <Type>[MediaTypeEnum];
  @override
  final String wireName = 'MediaTypeEnum';

  @override
  Object serialize(
    Serializers serializers,
    MediaTypeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  MediaTypeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => MediaTypeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$Media extends Media {
  @override
  final String? altText;
  @override
  final MediaTypeEnum? type;
  @override
  final String url;

  factory _$Media([void Function(MediaBuilder)? updates]) =>
      (MediaBuilder()..update(updates))._build();

  _$Media._({this.altText, this.type, required this.url}) : super._();
  @override
  Media rebuild(void Function(MediaBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  MediaBuilder toBuilder() => MediaBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Media &&
        altText == other.altText &&
        type == other.type &&
        url == other.url;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, altText.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, url.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Media')
          ..add('altText', altText)
          ..add('type', type)
          ..add('url', url))
        .toString();
  }
}

class MediaBuilder implements Builder<Media, MediaBuilder> {
  _$Media? _$v;

  String? _altText;
  String? get altText => _$this._altText;
  set altText(String? altText) => _$this._altText = altText;

  MediaTypeEnum? _type;
  MediaTypeEnum? get type => _$this._type;
  set type(MediaTypeEnum? type) => _$this._type = type;

  String? _url;
  String? get url => _$this._url;
  set url(String? url) => _$this._url = url;

  MediaBuilder() {
    Media._defaults(this);
  }

  MediaBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _altText = $v.altText;
      _type = $v.type;
      _url = $v.url;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Media other) {
    _$v = other as _$Media;
  }

  @override
  void update(void Function(MediaBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Media build() => _build();

  _$Media _build() {
    final _$result =
        _$v ??
        _$Media._(
          altText: altText,
          type: type,
          url: BuiltValueNullFieldError.checkNotNull(url, r'Media', 'url'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
