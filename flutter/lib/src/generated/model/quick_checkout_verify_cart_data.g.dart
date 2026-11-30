// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quick_checkout_verify_cart_data.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$QuickCheckoutVerifyCartData extends QuickCheckoutVerifyCartData {
  @override
  final BuiltMap<String, JsonObject?>? cartOrder;
  @override
  final JsonObject? paymentGatewayPayload;

  factory _$QuickCheckoutVerifyCartData([
    void Function(QuickCheckoutVerifyCartDataBuilder)? updates,
  ]) => (QuickCheckoutVerifyCartDataBuilder()..update(updates))._build();

  _$QuickCheckoutVerifyCartData._({this.cartOrder, this.paymentGatewayPayload})
    : super._();
  @override
  QuickCheckoutVerifyCartData rebuild(
    void Function(QuickCheckoutVerifyCartDataBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  QuickCheckoutVerifyCartDataBuilder toBuilder() =>
      QuickCheckoutVerifyCartDataBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is QuickCheckoutVerifyCartData &&
        cartOrder == other.cartOrder &&
        paymentGatewayPayload == other.paymentGatewayPayload;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, cartOrder.hashCode);
    _$hash = $jc(_$hash, paymentGatewayPayload.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'QuickCheckoutVerifyCartData')
          ..add('cartOrder', cartOrder)
          ..add('paymentGatewayPayload', paymentGatewayPayload))
        .toString();
  }
}

class QuickCheckoutVerifyCartDataBuilder
    implements
        Builder<
          QuickCheckoutVerifyCartData,
          QuickCheckoutVerifyCartDataBuilder
        > {
  _$QuickCheckoutVerifyCartData? _$v;

  MapBuilder<String, JsonObject?>? _cartOrder;
  MapBuilder<String, JsonObject?> get cartOrder =>
      _$this._cartOrder ??= MapBuilder<String, JsonObject?>();
  set cartOrder(MapBuilder<String, JsonObject?>? cartOrder) =>
      _$this._cartOrder = cartOrder;

  JsonObject? _paymentGatewayPayload;
  JsonObject? get paymentGatewayPayload => _$this._paymentGatewayPayload;
  set paymentGatewayPayload(JsonObject? paymentGatewayPayload) =>
      _$this._paymentGatewayPayload = paymentGatewayPayload;

  QuickCheckoutVerifyCartDataBuilder() {
    QuickCheckoutVerifyCartData._defaults(this);
  }

  QuickCheckoutVerifyCartDataBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _cartOrder = $v.cartOrder?.toBuilder();
      _paymentGatewayPayload = $v.paymentGatewayPayload;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(QuickCheckoutVerifyCartData other) {
    _$v = other as _$QuickCheckoutVerifyCartData;
  }

  @override
  void update(void Function(QuickCheckoutVerifyCartDataBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  QuickCheckoutVerifyCartData build() => _build();

  _$QuickCheckoutVerifyCartData _build() {
    _$QuickCheckoutVerifyCartData _$result;
    try {
      _$result =
          _$v ??
          _$QuickCheckoutVerifyCartData._(
            cartOrder: _cartOrder?.build(),
            paymentGatewayPayload: paymentGatewayPayload,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'cartOrder';
        _cartOrder?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'QuickCheckoutVerifyCartData',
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
