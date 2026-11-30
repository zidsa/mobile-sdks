// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_code.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PaymentCode extends PaymentCode {
  @override
  final CreatePaymentCommand createPaymentCommand;

  factory _$PaymentCode([void Function(PaymentCodeBuilder)? updates]) =>
      (PaymentCodeBuilder()..update(updates))._build();

  _$PaymentCode._({required this.createPaymentCommand}) : super._();
  @override
  PaymentCode rebuild(void Function(PaymentCodeBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PaymentCodeBuilder toBuilder() => PaymentCodeBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PaymentCode &&
        createPaymentCommand == other.createPaymentCommand;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, createPaymentCommand.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'PaymentCode',
    )..add('createPaymentCommand', createPaymentCommand)).toString();
  }
}

class PaymentCodeBuilder implements Builder<PaymentCode, PaymentCodeBuilder> {
  _$PaymentCode? _$v;

  CreatePaymentCommandBuilder? _createPaymentCommand;
  CreatePaymentCommandBuilder get createPaymentCommand =>
      _$this._createPaymentCommand ??= CreatePaymentCommandBuilder();
  set createPaymentCommand(CreatePaymentCommandBuilder? createPaymentCommand) =>
      _$this._createPaymentCommand = createPaymentCommand;

  PaymentCodeBuilder() {
    PaymentCode._defaults(this);
  }

  PaymentCodeBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _createPaymentCommand = $v.createPaymentCommand.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PaymentCode other) {
    _$v = other as _$PaymentCode;
  }

  @override
  void update(void Function(PaymentCodeBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PaymentCode build() => _build();

  _$PaymentCode _build() {
    _$PaymentCode _$result;
    try {
      _$result =
          _$v ??
          _$PaymentCode._(createPaymentCommand: createPaymentCommand.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'createPaymentCommand';
        createPaymentCommand.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'PaymentCode',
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
