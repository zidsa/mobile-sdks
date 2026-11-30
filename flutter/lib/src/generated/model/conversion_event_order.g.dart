// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'conversion_event_order.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ConversionEventOrder extends ConversionEventOrder {
  @override
  final String? currencyCode;
  @override
  final ConversionEventCustomer? customer;
  @override
  final bool? hasDifferentConsignee;
  @override
  final JsonObject? id;
  @override
  final bool? isGuestCustomer;
  @override
  final num? orderTotal;
  @override
  final BuiltList<ConversionEventProduct>? products;
  @override
  final ConversionEventShipping? shipping;

  factory _$ConversionEventOrder([
    void Function(ConversionEventOrderBuilder)? updates,
  ]) => (ConversionEventOrderBuilder()..update(updates))._build();

  _$ConversionEventOrder._({
    this.currencyCode,
    this.customer,
    this.hasDifferentConsignee,
    this.id,
    this.isGuestCustomer,
    this.orderTotal,
    this.products,
    this.shipping,
  }) : super._();
  @override
  ConversionEventOrder rebuild(
    void Function(ConversionEventOrderBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ConversionEventOrderBuilder toBuilder() =>
      ConversionEventOrderBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ConversionEventOrder &&
        currencyCode == other.currencyCode &&
        customer == other.customer &&
        hasDifferentConsignee == other.hasDifferentConsignee &&
        id == other.id &&
        isGuestCustomer == other.isGuestCustomer &&
        orderTotal == other.orderTotal &&
        products == other.products &&
        shipping == other.shipping;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, currencyCode.hashCode);
    _$hash = $jc(_$hash, customer.hashCode);
    _$hash = $jc(_$hash, hasDifferentConsignee.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, isGuestCustomer.hashCode);
    _$hash = $jc(_$hash, orderTotal.hashCode);
    _$hash = $jc(_$hash, products.hashCode);
    _$hash = $jc(_$hash, shipping.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ConversionEventOrder')
          ..add('currencyCode', currencyCode)
          ..add('customer', customer)
          ..add('hasDifferentConsignee', hasDifferentConsignee)
          ..add('id', id)
          ..add('isGuestCustomer', isGuestCustomer)
          ..add('orderTotal', orderTotal)
          ..add('products', products)
          ..add('shipping', shipping))
        .toString();
  }
}

class ConversionEventOrderBuilder
    implements Builder<ConversionEventOrder, ConversionEventOrderBuilder> {
  _$ConversionEventOrder? _$v;

  String? _currencyCode;
  String? get currencyCode => _$this._currencyCode;
  set currencyCode(String? currencyCode) => _$this._currencyCode = currencyCode;

  ConversionEventCustomerBuilder? _customer;
  ConversionEventCustomerBuilder get customer =>
      _$this._customer ??= ConversionEventCustomerBuilder();
  set customer(ConversionEventCustomerBuilder? customer) =>
      _$this._customer = customer;

  bool? _hasDifferentConsignee;
  bool? get hasDifferentConsignee => _$this._hasDifferentConsignee;
  set hasDifferentConsignee(bool? hasDifferentConsignee) =>
      _$this._hasDifferentConsignee = hasDifferentConsignee;

  JsonObject? _id;
  JsonObject? get id => _$this._id;
  set id(JsonObject? id) => _$this._id = id;

  bool? _isGuestCustomer;
  bool? get isGuestCustomer => _$this._isGuestCustomer;
  set isGuestCustomer(bool? isGuestCustomer) =>
      _$this._isGuestCustomer = isGuestCustomer;

  num? _orderTotal;
  num? get orderTotal => _$this._orderTotal;
  set orderTotal(num? orderTotal) => _$this._orderTotal = orderTotal;

  ListBuilder<ConversionEventProduct>? _products;
  ListBuilder<ConversionEventProduct> get products =>
      _$this._products ??= ListBuilder<ConversionEventProduct>();
  set products(ListBuilder<ConversionEventProduct>? products) =>
      _$this._products = products;

  ConversionEventShippingBuilder? _shipping;
  ConversionEventShippingBuilder get shipping =>
      _$this._shipping ??= ConversionEventShippingBuilder();
  set shipping(ConversionEventShippingBuilder? shipping) =>
      _$this._shipping = shipping;

  ConversionEventOrderBuilder() {
    ConversionEventOrder._defaults(this);
  }

  ConversionEventOrderBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _currencyCode = $v.currencyCode;
      _customer = $v.customer?.toBuilder();
      _hasDifferentConsignee = $v.hasDifferentConsignee;
      _id = $v.id;
      _isGuestCustomer = $v.isGuestCustomer;
      _orderTotal = $v.orderTotal;
      _products = $v.products?.toBuilder();
      _shipping = $v.shipping?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ConversionEventOrder other) {
    _$v = other as _$ConversionEventOrder;
  }

  @override
  void update(void Function(ConversionEventOrderBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ConversionEventOrder build() => _build();

  _$ConversionEventOrder _build() {
    _$ConversionEventOrder _$result;
    try {
      _$result =
          _$v ??
          _$ConversionEventOrder._(
            currencyCode: currencyCode,
            customer: _customer?.build(),
            hasDifferentConsignee: hasDifferentConsignee,
            id: id,
            isGuestCustomer: isGuestCustomer,
            orderTotal: orderTotal,
            products: _products?.build(),
            shipping: _shipping?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'customer';
        _customer?.build();

        _$failedField = 'products';
        _products?.build();
        _$failedField = 'shipping';
        _shipping?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ConversionEventOrder',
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
