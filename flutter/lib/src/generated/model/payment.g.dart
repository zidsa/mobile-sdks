// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Payment extends Payment {
  @override
  final BuiltList<BuiltMap<String, JsonObject?>>? invoice;
  @override
  final PaymentMethod method;

  factory _$Payment([void Function(PaymentBuilder)? updates]) =>
      (PaymentBuilder()..update(updates))._build();

  _$Payment._({this.invoice, required this.method}) : super._();
  @override
  Payment rebuild(void Function(PaymentBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PaymentBuilder toBuilder() => PaymentBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Payment &&
        invoice == other.invoice &&
        method == other.method;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, invoice.hashCode);
    _$hash = $jc(_$hash, method.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Payment')
          ..add('invoice', invoice)
          ..add('method', method))
        .toString();
  }
}

class PaymentBuilder implements Builder<Payment, PaymentBuilder> {
  _$Payment? _$v;

  ListBuilder<BuiltMap<String, JsonObject?>>? _invoice;
  ListBuilder<BuiltMap<String, JsonObject?>> get invoice =>
      _$this._invoice ??= ListBuilder<BuiltMap<String, JsonObject?>>();
  set invoice(ListBuilder<BuiltMap<String, JsonObject?>>? invoice) =>
      _$this._invoice = invoice;

  PaymentMethodBuilder? _method;
  PaymentMethodBuilder get method => _$this._method ??= PaymentMethodBuilder();
  set method(PaymentMethodBuilder? method) => _$this._method = method;

  PaymentBuilder() {
    Payment._defaults(this);
  }

  PaymentBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _invoice = $v.invoice?.toBuilder();
      _method = $v.method.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Payment other) {
    _$v = other as _$Payment;
  }

  @override
  void update(void Function(PaymentBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Payment build() => _build();

  _$Payment _build() {
    _$Payment _$result;
    try {
      _$result =
          _$v ??
          _$Payment._(invoice: _invoice?.build(), method: method.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'invoice';
        _invoice?.build();
        _$failedField = 'method';
        method.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'Payment',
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
