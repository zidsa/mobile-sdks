// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_slip_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TransactionSlipResponse extends TransactionSlipResponse {
  @override
  final Order order;

  factory _$TransactionSlipResponse([
    void Function(TransactionSlipResponseBuilder)? updates,
  ]) => (TransactionSlipResponseBuilder()..update(updates))._build();

  _$TransactionSlipResponse._({required this.order}) : super._();
  @override
  TransactionSlipResponse rebuild(
    void Function(TransactionSlipResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  TransactionSlipResponseBuilder toBuilder() =>
      TransactionSlipResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TransactionSlipResponse && order == other.order;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, order.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'TransactionSlipResponse',
    )..add('order', order)).toString();
  }
}

class TransactionSlipResponseBuilder
    implements
        Builder<TransactionSlipResponse, TransactionSlipResponseBuilder> {
  _$TransactionSlipResponse? _$v;

  OrderBuilder? _order;
  OrderBuilder get order => _$this._order ??= OrderBuilder();
  set order(OrderBuilder? order) => _$this._order = order;

  TransactionSlipResponseBuilder() {
    TransactionSlipResponse._defaults(this);
  }

  TransactionSlipResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _order = $v.order.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TransactionSlipResponse other) {
    _$v = other as _$TransactionSlipResponse;
  }

  @override
  void update(void Function(TransactionSlipResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TransactionSlipResponse build() => _build();

  _$TransactionSlipResponse _build() {
    _$TransactionSlipResponse _$result;
    try {
      _$result = _$v ?? _$TransactionSlipResponse._(order: order.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'order';
        order.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'TransactionSlipResponse',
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
