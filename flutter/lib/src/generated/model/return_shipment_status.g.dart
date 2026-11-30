// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'return_shipment_status.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ReturnShipmentStatus extends ReturnShipmentStatus {
  @override
  final String code;
  @override
  final String name;

  factory _$ReturnShipmentStatus([
    void Function(ReturnShipmentStatusBuilder)? updates,
  ]) => (ReturnShipmentStatusBuilder()..update(updates))._build();

  _$ReturnShipmentStatus._({required this.code, required this.name})
    : super._();
  @override
  ReturnShipmentStatus rebuild(
    void Function(ReturnShipmentStatusBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ReturnShipmentStatusBuilder toBuilder() =>
      ReturnShipmentStatusBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ReturnShipmentStatus &&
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
    return (newBuiltValueToStringHelper(r'ReturnShipmentStatus')
          ..add('code', code)
          ..add('name', name))
        .toString();
  }
}

class ReturnShipmentStatusBuilder
    implements Builder<ReturnShipmentStatus, ReturnShipmentStatusBuilder> {
  _$ReturnShipmentStatus? _$v;

  String? _code;
  String? get code => _$this._code;
  set code(String? code) => _$this._code = code;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  ReturnShipmentStatusBuilder() {
    ReturnShipmentStatus._defaults(this);
  }

  ReturnShipmentStatusBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _code = $v.code;
      _name = $v.name;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ReturnShipmentStatus other) {
    _$v = other as _$ReturnShipmentStatus;
  }

  @override
  void update(void Function(ReturnShipmentStatusBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ReturnShipmentStatus build() => _build();

  _$ReturnShipmentStatus _build() {
    final _$result =
        _$v ??
        _$ReturnShipmentStatus._(
          code: BuiltValueNullFieldError.checkNotNull(
            code,
            r'ReturnShipmentStatus',
            'code',
          ),
          name: BuiltValueNullFieldError.checkNotNull(
            name,
            r'ReturnShipmentStatus',
            'name',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
