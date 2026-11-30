// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_consignee.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$OrderConsignee extends OrderConsignee {
  @override
  final String? email;
  @override
  final String? mobile;
  @override
  final String? name;

  factory _$OrderConsignee([void Function(OrderConsigneeBuilder)? updates]) =>
      (OrderConsigneeBuilder()..update(updates))._build();

  _$OrderConsignee._({this.email, this.mobile, this.name}) : super._();
  @override
  OrderConsignee rebuild(void Function(OrderConsigneeBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  OrderConsigneeBuilder toBuilder() => OrderConsigneeBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is OrderConsignee &&
        email == other.email &&
        mobile == other.mobile &&
        name == other.name;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, mobile.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'OrderConsignee')
          ..add('email', email)
          ..add('mobile', mobile)
          ..add('name', name))
        .toString();
  }
}

class OrderConsigneeBuilder
    implements Builder<OrderConsignee, OrderConsigneeBuilder> {
  _$OrderConsignee? _$v;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  String? _mobile;
  String? get mobile => _$this._mobile;
  set mobile(String? mobile) => _$this._mobile = mobile;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  OrderConsigneeBuilder() {
    OrderConsignee._defaults(this);
  }

  OrderConsigneeBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _email = $v.email;
      _mobile = $v.mobile;
      _name = $v.name;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(OrderConsignee other) {
    _$v = other as _$OrderConsignee;
  }

  @override
  void update(void Function(OrderConsigneeBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  OrderConsignee build() => _build();

  _$OrderConsignee _build() {
    final _$result =
        _$v ?? _$OrderConsignee._(email: email, mobile: mobile, name: name);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
