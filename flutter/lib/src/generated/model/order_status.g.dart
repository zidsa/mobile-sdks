// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_status.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$OrderStatus extends OrderStatus {
  @override
  final String code;
  @override
  final String name;

  factory _$OrderStatus([void Function(OrderStatusBuilder)? updates]) =>
      (OrderStatusBuilder()..update(updates))._build();

  _$OrderStatus._({required this.code, required this.name}) : super._();
  @override
  OrderStatus rebuild(void Function(OrderStatusBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  OrderStatusBuilder toBuilder() => OrderStatusBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is OrderStatus && code == other.code && name == other.name;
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
    return (newBuiltValueToStringHelper(r'OrderStatus')
          ..add('code', code)
          ..add('name', name))
        .toString();
  }
}

class OrderStatusBuilder implements Builder<OrderStatus, OrderStatusBuilder> {
  _$OrderStatus? _$v;

  String? _code;
  String? get code => _$this._code;
  set code(String? code) => _$this._code = code;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  OrderStatusBuilder() {
    OrderStatus._defaults(this);
  }

  OrderStatusBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _code = $v.code;
      _name = $v.name;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(OrderStatus other) {
    _$v = other as _$OrderStatus;
  }

  @override
  void update(void Function(OrderStatusBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  OrderStatus build() => _build();

  _$OrderStatus _build() {
    final _$result =
        _$v ??
        _$OrderStatus._(
          code: BuiltValueNullFieldError.checkNotNull(
            code,
            r'OrderStatus',
            'code',
          ),
          name: BuiltValueNullFieldError.checkNotNull(
            name,
            r'OrderStatus',
            'name',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
