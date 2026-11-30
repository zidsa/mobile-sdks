// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'return_request_payment_status.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ReturnRequestPaymentStatusCodeEnum
_$returnRequestPaymentStatusCodeEnum_pending =
    const ReturnRequestPaymentStatusCodeEnum._('pending');
const ReturnRequestPaymentStatusCodeEnum
_$returnRequestPaymentStatusCodeEnum_paid =
    const ReturnRequestPaymentStatusCodeEnum._('paid');
const ReturnRequestPaymentStatusCodeEnum
_$returnRequestPaymentStatusCodeEnum_failed =
    const ReturnRequestPaymentStatusCodeEnum._('failed');
const ReturnRequestPaymentStatusCodeEnum
_$returnRequestPaymentStatusCodeEnum_cancelled =
    const ReturnRequestPaymentStatusCodeEnum._('cancelled');

ReturnRequestPaymentStatusCodeEnum _$returnRequestPaymentStatusCodeEnumValueOf(
  String name,
) {
  switch (name) {
    case 'pending':
      return _$returnRequestPaymentStatusCodeEnum_pending;
    case 'paid':
      return _$returnRequestPaymentStatusCodeEnum_paid;
    case 'failed':
      return _$returnRequestPaymentStatusCodeEnum_failed;
    case 'cancelled':
      return _$returnRequestPaymentStatusCodeEnum_cancelled;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ReturnRequestPaymentStatusCodeEnum>
_$returnRequestPaymentStatusCodeEnumValues =
    BuiltSet<ReturnRequestPaymentStatusCodeEnum>(
      const <ReturnRequestPaymentStatusCodeEnum>[
        _$returnRequestPaymentStatusCodeEnum_pending,
        _$returnRequestPaymentStatusCodeEnum_paid,
        _$returnRequestPaymentStatusCodeEnum_failed,
        _$returnRequestPaymentStatusCodeEnum_cancelled,
      ],
    );

Serializer<ReturnRequestPaymentStatusCodeEnum>
_$returnRequestPaymentStatusCodeEnumSerializer =
    _$ReturnRequestPaymentStatusCodeEnumSerializer();

class _$ReturnRequestPaymentStatusCodeEnumSerializer
    implements PrimitiveSerializer<ReturnRequestPaymentStatusCodeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'pending': 'pending',
    'paid': 'paid',
    'failed': 'failed',
    'cancelled': 'cancelled',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'pending': 'pending',
    'paid': 'paid',
    'failed': 'failed',
    'cancelled': 'cancelled',
  };

  @override
  final Iterable<Type> types = const <Type>[ReturnRequestPaymentStatusCodeEnum];
  @override
  final String wireName = 'ReturnRequestPaymentStatusCodeEnum';

  @override
  Object serialize(
    Serializers serializers,
    ReturnRequestPaymentStatusCodeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  ReturnRequestPaymentStatusCodeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => ReturnRequestPaymentStatusCodeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$ReturnRequestPaymentStatus extends ReturnRequestPaymentStatus {
  @override
  final ReturnRequestPaymentStatusCodeEnum code;
  @override
  final String name;

  factory _$ReturnRequestPaymentStatus([
    void Function(ReturnRequestPaymentStatusBuilder)? updates,
  ]) => (ReturnRequestPaymentStatusBuilder()..update(updates))._build();

  _$ReturnRequestPaymentStatus._({required this.code, required this.name})
    : super._();
  @override
  ReturnRequestPaymentStatus rebuild(
    void Function(ReturnRequestPaymentStatusBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ReturnRequestPaymentStatusBuilder toBuilder() =>
      ReturnRequestPaymentStatusBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ReturnRequestPaymentStatus &&
        code == other.code &&
        name == other.name;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ReturnRequestPaymentStatus')
          ..add('code', code)
          ..add('name', name))
        .toString();
  }
}

class ReturnRequestPaymentStatusBuilder
    implements
        Builder<ReturnRequestPaymentStatus, ReturnRequestPaymentStatusBuilder> {
  _$ReturnRequestPaymentStatus? _$v;

  ReturnRequestPaymentStatusCodeEnum? _code;
  ReturnRequestPaymentStatusCodeEnum? get code => _$this._code;
  set code(ReturnRequestPaymentStatusCodeEnum? code) => _$this._code = code;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  ReturnRequestPaymentStatusBuilder() {
    ReturnRequestPaymentStatus._defaults(this);
  }

  ReturnRequestPaymentStatusBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _code = $v.code;
      _name = $v.name;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ReturnRequestPaymentStatus other) {
    _$v = other as _$ReturnRequestPaymentStatus;
  }

  @override
  void update(void Function(ReturnRequestPaymentStatusBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ReturnRequestPaymentStatus build() => _build();

  _$ReturnRequestPaymentStatus _build() {
    final _$result =
        _$v ??
        _$ReturnRequestPaymentStatus._(
          code: BuiltValueNullFieldError.checkNotNull(
            code,
            r'ReturnRequestPaymentStatus',
            'code',
          ),
          name: BuiltValueNullFieldError.checkNotNull(
            name,
            r'ReturnRequestPaymentStatus',
            'name',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
