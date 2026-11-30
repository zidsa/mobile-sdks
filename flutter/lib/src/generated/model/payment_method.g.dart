// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_method.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PaymentMethod extends PaymentMethod {
  @override
  final String code;
  @override
  final String name;
  @override
  final String? transactionStatus;
  @override
  final String? transactionStatusName;
  @override
  final String type;

  factory _$PaymentMethod([void Function(PaymentMethodBuilder)? updates]) =>
      (PaymentMethodBuilder()..update(updates))._build();

  _$PaymentMethod._({
    required this.code,
    required this.name,
    this.transactionStatus,
    this.transactionStatusName,
    required this.type,
  }) : super._();
  @override
  PaymentMethod rebuild(void Function(PaymentMethodBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PaymentMethodBuilder toBuilder() => PaymentMethodBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PaymentMethod &&
        code == other.code &&
        name == other.name &&
        transactionStatus == other.transactionStatus &&
        transactionStatusName == other.transactionStatusName &&
        type == other.type;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, transactionStatus.hashCode);
    _$hash = $jc(_$hash, transactionStatusName.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PaymentMethod')
          ..add('code', code)
          ..add('name', name)
          ..add('transactionStatus', transactionStatus)
          ..add('transactionStatusName', transactionStatusName)
          ..add('type', type))
        .toString();
  }
}

class PaymentMethodBuilder
    implements Builder<PaymentMethod, PaymentMethodBuilder> {
  _$PaymentMethod? _$v;

  String? _code;
  String? get code => _$this._code;
  set code(String? code) => _$this._code = code;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _transactionStatus;
  String? get transactionStatus => _$this._transactionStatus;
  set transactionStatus(String? transactionStatus) =>
      _$this._transactionStatus = transactionStatus;

  String? _transactionStatusName;
  String? get transactionStatusName => _$this._transactionStatusName;
  set transactionStatusName(String? transactionStatusName) =>
      _$this._transactionStatusName = transactionStatusName;

  String? _type;
  String? get type => _$this._type;
  set type(String? type) => _$this._type = type;

  PaymentMethodBuilder() {
    PaymentMethod._defaults(this);
  }

  PaymentMethodBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _code = $v.code;
      _name = $v.name;
      _transactionStatus = $v.transactionStatus;
      _transactionStatusName = $v.transactionStatusName;
      _type = $v.type;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PaymentMethod other) {
    _$v = other as _$PaymentMethod;
  }

  @override
  void update(void Function(PaymentMethodBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PaymentMethod build() => _build();

  _$PaymentMethod _build() {
    final _$result =
        _$v ??
        _$PaymentMethod._(
          code: BuiltValueNullFieldError.checkNotNull(
            code,
            r'PaymentMethod',
            'code',
          ),
          name: BuiltValueNullFieldError.checkNotNull(
            name,
            r'PaymentMethod',
            'name',
          ),
          transactionStatus: transactionStatus,
          transactionStatusName: transactionStatusName,
          type: BuiltValueNullFieldError.checkNotNull(
            type,
            r'PaymentMethod',
            'type',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
