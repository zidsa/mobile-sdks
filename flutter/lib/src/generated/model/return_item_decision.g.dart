// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'return_item_decision.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ReturnItemDecisionCodeEnum _$returnItemDecisionCodeEnum_pending =
    const ReturnItemDecisionCodeEnum._('pending');
const ReturnItemDecisionCodeEnum _$returnItemDecisionCodeEnum_accepted =
    const ReturnItemDecisionCodeEnum._('accepted');
const ReturnItemDecisionCodeEnum _$returnItemDecisionCodeEnum_rejected =
    const ReturnItemDecisionCodeEnum._('rejected');

ReturnItemDecisionCodeEnum _$returnItemDecisionCodeEnumValueOf(String name) {
  switch (name) {
    case 'pending':
      return _$returnItemDecisionCodeEnum_pending;
    case 'accepted':
      return _$returnItemDecisionCodeEnum_accepted;
    case 'rejected':
      return _$returnItemDecisionCodeEnum_rejected;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ReturnItemDecisionCodeEnum> _$returnItemDecisionCodeEnumValues =
    BuiltSet<ReturnItemDecisionCodeEnum>(const <ReturnItemDecisionCodeEnum>[
      _$returnItemDecisionCodeEnum_pending,
      _$returnItemDecisionCodeEnum_accepted,
      _$returnItemDecisionCodeEnum_rejected,
    ]);

Serializer<ReturnItemDecisionCodeEnum> _$returnItemDecisionCodeEnumSerializer =
    _$ReturnItemDecisionCodeEnumSerializer();

class _$ReturnItemDecisionCodeEnumSerializer
    implements PrimitiveSerializer<ReturnItemDecisionCodeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'pending': 'pending',
    'accepted': 'accepted',
    'rejected': 'rejected',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'pending': 'pending',
    'accepted': 'accepted',
    'rejected': 'rejected',
  };

  @override
  final Iterable<Type> types = const <Type>[ReturnItemDecisionCodeEnum];
  @override
  final String wireName = 'ReturnItemDecisionCodeEnum';

  @override
  Object serialize(
    Serializers serializers,
    ReturnItemDecisionCodeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  ReturnItemDecisionCodeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => ReturnItemDecisionCodeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$ReturnItemDecision extends ReturnItemDecision {
  @override
  final ReturnItemDecisionCodeEnum code;
  @override
  final String name;

  factory _$ReturnItemDecision([
    void Function(ReturnItemDecisionBuilder)? updates,
  ]) => (ReturnItemDecisionBuilder()..update(updates))._build();

  _$ReturnItemDecision._({required this.code, required this.name}) : super._();
  @override
  ReturnItemDecision rebuild(
    void Function(ReturnItemDecisionBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ReturnItemDecisionBuilder toBuilder() =>
      ReturnItemDecisionBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ReturnItemDecision &&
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
    return (newBuiltValueToStringHelper(r'ReturnItemDecision')
          ..add('code', code)
          ..add('name', name))
        .toString();
  }
}

class ReturnItemDecisionBuilder
    implements Builder<ReturnItemDecision, ReturnItemDecisionBuilder> {
  _$ReturnItemDecision? _$v;

  ReturnItemDecisionCodeEnum? _code;
  ReturnItemDecisionCodeEnum? get code => _$this._code;
  set code(ReturnItemDecisionCodeEnum? code) => _$this._code = code;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  ReturnItemDecisionBuilder() {
    ReturnItemDecision._defaults(this);
  }

  ReturnItemDecisionBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _code = $v.code;
      _name = $v.name;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ReturnItemDecision other) {
    _$v = other as _$ReturnItemDecision;
  }

  @override
  void update(void Function(ReturnItemDecisionBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ReturnItemDecision build() => _build();

  _$ReturnItemDecision _build() {
    final _$result =
        _$v ??
        _$ReturnItemDecision._(
          code: BuiltValueNullFieldError.checkNotNull(
            code,
            r'ReturnItemDecision',
            'code',
          ),
          name: BuiltValueNullFieldError.checkNotNull(
            name,
            r'ReturnItemDecision',
            'name',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
