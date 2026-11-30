// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response_metadata.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ResponseMetadataStatusEnum _$responseMetadataStatusEnum_success =
    const ResponseMetadataStatusEnum._('success');
const ResponseMetadataStatusEnum _$responseMetadataStatusEnum_error =
    const ResponseMetadataStatusEnum._('error');

ResponseMetadataStatusEnum _$responseMetadataStatusEnumValueOf(String name) {
  switch (name) {
    case 'success':
      return _$responseMetadataStatusEnum_success;
    case 'error':
      return _$responseMetadataStatusEnum_error;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ResponseMetadataStatusEnum> _$responseMetadataStatusEnumValues =
    BuiltSet<ResponseMetadataStatusEnum>(const <ResponseMetadataStatusEnum>[
      _$responseMetadataStatusEnum_success,
      _$responseMetadataStatusEnum_error,
    ]);

Serializer<ResponseMetadataStatusEnum> _$responseMetadataStatusEnumSerializer =
    _$ResponseMetadataStatusEnumSerializer();

class _$ResponseMetadataStatusEnumSerializer
    implements PrimitiveSerializer<ResponseMetadataStatusEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'success': 'success',
    'error': 'error',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'success': 'success',
    'error': 'error',
  };

  @override
  final Iterable<Type> types = const <Type>[ResponseMetadataStatusEnum];
  @override
  final String wireName = 'ResponseMetadataStatusEnum';

  @override
  Object serialize(
    Serializers serializers,
    ResponseMetadataStatusEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  ResponseMetadataStatusEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => ResponseMetadataStatusEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$ResponseMetadata extends ResponseMetadata {
  @override
  final BuiltMap<String, BuiltList<CapabilityVersion>>? capabilities;
  @override
  final ResponseMetadataStatusEnum? status;
  @override
  final String? version;

  factory _$ResponseMetadata([
    void Function(ResponseMetadataBuilder)? updates,
  ]) => (ResponseMetadataBuilder()..update(updates))._build();

  _$ResponseMetadata._({this.capabilities, this.status, this.version})
    : super._();
  @override
  ResponseMetadata rebuild(void Function(ResponseMetadataBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ResponseMetadataBuilder toBuilder() =>
      ResponseMetadataBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ResponseMetadata &&
        capabilities == other.capabilities &&
        status == other.status &&
        version == other.version;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, capabilities.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, version.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ResponseMetadata')
          ..add('capabilities', capabilities)
          ..add('status', status)
          ..add('version', version))
        .toString();
  }
}

class ResponseMetadataBuilder
    implements Builder<ResponseMetadata, ResponseMetadataBuilder> {
  _$ResponseMetadata? _$v;

  MapBuilder<String, BuiltList<CapabilityVersion>>? _capabilities;
  MapBuilder<String, BuiltList<CapabilityVersion>> get capabilities =>
      _$this._capabilities ??=
          MapBuilder<String, BuiltList<CapabilityVersion>>();
  set capabilities(
    MapBuilder<String, BuiltList<CapabilityVersion>>? capabilities,
  ) => _$this._capabilities = capabilities;

  ResponseMetadataStatusEnum? _status;
  ResponseMetadataStatusEnum? get status => _$this._status;
  set status(ResponseMetadataStatusEnum? status) => _$this._status = status;

  String? _version;
  String? get version => _$this._version;
  set version(String? version) => _$this._version = version;

  ResponseMetadataBuilder() {
    ResponseMetadata._defaults(this);
  }

  ResponseMetadataBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _capabilities = $v.capabilities?.toBuilder();
      _status = $v.status;
      _version = $v.version;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ResponseMetadata other) {
    _$v = other as _$ResponseMetadata;
  }

  @override
  void update(void Function(ResponseMetadataBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ResponseMetadata build() => _build();

  _$ResponseMetadata _build() {
    _$ResponseMetadata _$result;
    try {
      _$result =
          _$v ??
          _$ResponseMetadata._(
            capabilities: _capabilities?.build(),
            status: status,
            version: version,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'capabilities';
        _capabilities?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ResponseMetadata',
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
