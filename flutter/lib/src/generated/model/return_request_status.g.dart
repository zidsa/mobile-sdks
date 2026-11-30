// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'return_request_status.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ReturnRequestStatusCodeEnum
_$returnRequestStatusCodeEnum_pendingApproval =
    const ReturnRequestStatusCodeEnum._('pendingApproval');
const ReturnRequestStatusCodeEnum
_$returnRequestStatusCodeEnum_awaitingPayment =
    const ReturnRequestStatusCodeEnum._('awaitingPayment');
const ReturnRequestStatusCodeEnum _$returnRequestStatusCodeEnum_approved =
    const ReturnRequestStatusCodeEnum._('approved');
const ReturnRequestStatusCodeEnum _$returnRequestStatusCodeEnum_rejected =
    const ReturnRequestStatusCodeEnum._('rejected');
const ReturnRequestStatusCodeEnum _$returnRequestStatusCodeEnum_cancelled =
    const ReturnRequestStatusCodeEnum._('cancelled');
const ReturnRequestStatusCodeEnum _$returnRequestStatusCodeEnum_inProgress =
    const ReturnRequestStatusCodeEnum._('inProgress');
const ReturnRequestStatusCodeEnum _$returnRequestStatusCodeEnum_completed =
    const ReturnRequestStatusCodeEnum._('completed');

ReturnRequestStatusCodeEnum _$returnRequestStatusCodeEnumValueOf(String name) {
  switch (name) {
    case 'pendingApproval':
      return _$returnRequestStatusCodeEnum_pendingApproval;
    case 'awaitingPayment':
      return _$returnRequestStatusCodeEnum_awaitingPayment;
    case 'approved':
      return _$returnRequestStatusCodeEnum_approved;
    case 'rejected':
      return _$returnRequestStatusCodeEnum_rejected;
    case 'cancelled':
      return _$returnRequestStatusCodeEnum_cancelled;
    case 'inProgress':
      return _$returnRequestStatusCodeEnum_inProgress;
    case 'completed':
      return _$returnRequestStatusCodeEnum_completed;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ReturnRequestStatusCodeEnum>
_$returnRequestStatusCodeEnumValues =
    BuiltSet<ReturnRequestStatusCodeEnum>(const <ReturnRequestStatusCodeEnum>[
      _$returnRequestStatusCodeEnum_pendingApproval,
      _$returnRequestStatusCodeEnum_awaitingPayment,
      _$returnRequestStatusCodeEnum_approved,
      _$returnRequestStatusCodeEnum_rejected,
      _$returnRequestStatusCodeEnum_cancelled,
      _$returnRequestStatusCodeEnum_inProgress,
      _$returnRequestStatusCodeEnum_completed,
    ]);

Serializer<ReturnRequestStatusCodeEnum>
_$returnRequestStatusCodeEnumSerializer =
    _$ReturnRequestStatusCodeEnumSerializer();

class _$ReturnRequestStatusCodeEnumSerializer
    implements PrimitiveSerializer<ReturnRequestStatusCodeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'pendingApproval': 'pending_approval',
    'awaitingPayment': 'awaiting_payment',
    'approved': 'approved',
    'rejected': 'rejected',
    'cancelled': 'cancelled',
    'inProgress': 'in_progress',
    'completed': 'completed',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'pending_approval': 'pendingApproval',
    'awaiting_payment': 'awaitingPayment',
    'approved': 'approved',
    'rejected': 'rejected',
    'cancelled': 'cancelled',
    'in_progress': 'inProgress',
    'completed': 'completed',
  };

  @override
  final Iterable<Type> types = const <Type>[ReturnRequestStatusCodeEnum];
  @override
  final String wireName = 'ReturnRequestStatusCodeEnum';

  @override
  Object serialize(
    Serializers serializers,
    ReturnRequestStatusCodeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  ReturnRequestStatusCodeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => ReturnRequestStatusCodeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$ReturnRequestStatus extends ReturnRequestStatus {
  @override
  final ReturnRequestStatusCodeEnum code;
  @override
  final String name;

  factory _$ReturnRequestStatus([
    void Function(ReturnRequestStatusBuilder)? updates,
  ]) => (ReturnRequestStatusBuilder()..update(updates))._build();

  _$ReturnRequestStatus._({required this.code, required this.name}) : super._();
  @override
  ReturnRequestStatus rebuild(
    void Function(ReturnRequestStatusBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ReturnRequestStatusBuilder toBuilder() =>
      ReturnRequestStatusBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ReturnRequestStatus &&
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
    return (newBuiltValueToStringHelper(r'ReturnRequestStatus')
          ..add('code', code)
          ..add('name', name))
        .toString();
  }
}

class ReturnRequestStatusBuilder
    implements Builder<ReturnRequestStatus, ReturnRequestStatusBuilder> {
  _$ReturnRequestStatus? _$v;

  ReturnRequestStatusCodeEnum? _code;
  ReturnRequestStatusCodeEnum? get code => _$this._code;
  set code(ReturnRequestStatusCodeEnum? code) => _$this._code = code;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  ReturnRequestStatusBuilder() {
    ReturnRequestStatus._defaults(this);
  }

  ReturnRequestStatusBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _code = $v.code;
      _name = $v.name;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ReturnRequestStatus other) {
    _$v = other as _$ReturnRequestStatus;
  }

  @override
  void update(void Function(ReturnRequestStatusBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ReturnRequestStatus build() => _build();

  _$ReturnRequestStatus _build() {
    final _$result =
        _$v ??
        _$ReturnRequestStatus._(
          code: BuiltValueNullFieldError.checkNotNull(
            code,
            r'ReturnRequestStatus',
            'code',
          ),
          name: BuiltValueNullFieldError.checkNotNull(
            name,
            r'ReturnRequestStatus',
            'name',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
