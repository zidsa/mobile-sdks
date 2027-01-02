// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'emkan_order_status_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const EmkanOrderStatusResponseStatusEnum
_$emkanOrderStatusResponseStatusEnum_waiting =
    const EmkanOrderStatusResponseStatusEnum._('waiting');
const EmkanOrderStatusResponseStatusEnum
_$emkanOrderStatusResponseStatusEnum_placed =
    const EmkanOrderStatusResponseStatusEnum._('placed');

EmkanOrderStatusResponseStatusEnum _$emkanOrderStatusResponseStatusEnumValueOf(
  String name,
) {
  switch (name) {
    case 'waiting':
      return _$emkanOrderStatusResponseStatusEnum_waiting;
    case 'placed':
      return _$emkanOrderStatusResponseStatusEnum_placed;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<EmkanOrderStatusResponseStatusEnum>
_$emkanOrderStatusResponseStatusEnumValues =
    BuiltSet<EmkanOrderStatusResponseStatusEnum>(
      const <EmkanOrderStatusResponseStatusEnum>[
        _$emkanOrderStatusResponseStatusEnum_waiting,
        _$emkanOrderStatusResponseStatusEnum_placed,
      ],
    );

Serializer<EmkanOrderStatusResponseStatusEnum>
_$emkanOrderStatusResponseStatusEnumSerializer =
    _$EmkanOrderStatusResponseStatusEnumSerializer();

class _$EmkanOrderStatusResponseStatusEnumSerializer
    implements PrimitiveSerializer<EmkanOrderStatusResponseStatusEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'waiting': 'waiting',
    'placed': 'placed',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'waiting': 'waiting',
    'placed': 'placed',
  };

  @override
  final Iterable<Type> types = const <Type>[EmkanOrderStatusResponseStatusEnum];
  @override
  final String wireName = 'EmkanOrderStatusResponseStatusEnum';

  @override
  Object serialize(
    Serializers serializers,
    EmkanOrderStatusResponseStatusEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  EmkanOrderStatusResponseStatusEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => EmkanOrderStatusResponseStatusEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$EmkanOrderStatusResponse extends EmkanOrderStatusResponse {
  @override
  final EmkanOrderStatusResponseStatusEnum status;

  factory _$EmkanOrderStatusResponse([
    void Function(EmkanOrderStatusResponseBuilder)? updates,
  ]) => (EmkanOrderStatusResponseBuilder()..update(updates))._build();

  _$EmkanOrderStatusResponse._({required this.status}) : super._();
  @override
  EmkanOrderStatusResponse rebuild(
    void Function(EmkanOrderStatusResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  EmkanOrderStatusResponseBuilder toBuilder() =>
      EmkanOrderStatusResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is EmkanOrderStatusResponse && status == other.status;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'EmkanOrderStatusResponse',
    )..add('status', status)).toString();
  }
}

class EmkanOrderStatusResponseBuilder
    implements
        Builder<EmkanOrderStatusResponse, EmkanOrderStatusResponseBuilder> {
  _$EmkanOrderStatusResponse? _$v;

  EmkanOrderStatusResponseStatusEnum? _status;
  EmkanOrderStatusResponseStatusEnum? get status => _$this._status;
  set status(EmkanOrderStatusResponseStatusEnum? status) =>
      _$this._status = status;

  EmkanOrderStatusResponseBuilder() {
    EmkanOrderStatusResponse._defaults(this);
  }

  EmkanOrderStatusResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _status = $v.status;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(EmkanOrderStatusResponse other) {
    _$v = other as _$EmkanOrderStatusResponse;
  }

  @override
  void update(void Function(EmkanOrderStatusResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  EmkanOrderStatusResponse build() => _build();

  _$EmkanOrderStatusResponse _build() {
    final _$result =
        _$v ??
        _$EmkanOrderStatusResponse._(
          status: BuiltValueNullFieldError.checkNotNull(
            status,
            r'EmkanOrderStatusResponse',
            'status',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
