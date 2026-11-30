// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'return_request_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ReturnRequestResponse extends ReturnRequestResponse {
  @override
  final ReturnRequestAddress address;
  @override
  final int addressId;
  @override
  final DateTime createdAt;
  @override
  final ReturnShippingFee? fee;
  @override
  final int id;
  @override
  final int orderId;
  @override
  final ReturnRequestPayment? payment;
  @override
  final BuiltList<ReturnRequestProduct> products;
  @override
  final int productsCount;
  @override
  final ReturnShipment? shipment;
  @override
  final ReturnRequestStatus status;
  @override
  final num total;
  @override
  final String totalString;
  @override
  final DateTime updatedAt;

  factory _$ReturnRequestResponse([
    void Function(ReturnRequestResponseBuilder)? updates,
  ]) => (ReturnRequestResponseBuilder()..update(updates))._build();

  _$ReturnRequestResponse._({
    required this.address,
    required this.addressId,
    required this.createdAt,
    this.fee,
    required this.id,
    required this.orderId,
    this.payment,
    required this.products,
    required this.productsCount,
    this.shipment,
    required this.status,
    required this.total,
    required this.totalString,
    required this.updatedAt,
  }) : super._();
  @override
  ReturnRequestResponse rebuild(
    void Function(ReturnRequestResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ReturnRequestResponseBuilder toBuilder() =>
      ReturnRequestResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ReturnRequestResponse &&
        address == other.address &&
        addressId == other.addressId &&
        createdAt == other.createdAt &&
        fee == other.fee &&
        id == other.id &&
        orderId == other.orderId &&
        payment == other.payment &&
        products == other.products &&
        productsCount == other.productsCount &&
        shipment == other.shipment &&
        status == other.status &&
        total == other.total &&
        totalString == other.totalString &&
        updatedAt == other.updatedAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, address.hashCode);
    _$hash = $jc(_$hash, addressId.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, fee.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, orderId.hashCode);
    _$hash = $jc(_$hash, payment.hashCode);
    _$hash = $jc(_$hash, products.hashCode);
    _$hash = $jc(_$hash, productsCount.hashCode);
    _$hash = $jc(_$hash, shipment.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, total.hashCode);
    _$hash = $jc(_$hash, totalString.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ReturnRequestResponse')
          ..add('address', address)
          ..add('addressId', addressId)
          ..add('createdAt', createdAt)
          ..add('fee', fee)
          ..add('id', id)
          ..add('orderId', orderId)
          ..add('payment', payment)
          ..add('products', products)
          ..add('productsCount', productsCount)
          ..add('shipment', shipment)
          ..add('status', status)
          ..add('total', total)
          ..add('totalString', totalString)
          ..add('updatedAt', updatedAt))
        .toString();
  }
}

class ReturnRequestResponseBuilder
    implements Builder<ReturnRequestResponse, ReturnRequestResponseBuilder> {
  _$ReturnRequestResponse? _$v;

  ReturnRequestAddressBuilder? _address;
  ReturnRequestAddressBuilder get address =>
      _$this._address ??= ReturnRequestAddressBuilder();
  set address(ReturnRequestAddressBuilder? address) =>
      _$this._address = address;

  int? _addressId;
  int? get addressId => _$this._addressId;
  set addressId(int? addressId) => _$this._addressId = addressId;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  ReturnShippingFeeBuilder? _fee;
  ReturnShippingFeeBuilder get fee =>
      _$this._fee ??= ReturnShippingFeeBuilder();
  set fee(ReturnShippingFeeBuilder? fee) => _$this._fee = fee;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  int? _orderId;
  int? get orderId => _$this._orderId;
  set orderId(int? orderId) => _$this._orderId = orderId;

  ReturnRequestPaymentBuilder? _payment;
  ReturnRequestPaymentBuilder get payment =>
      _$this._payment ??= ReturnRequestPaymentBuilder();
  set payment(ReturnRequestPaymentBuilder? payment) =>
      _$this._payment = payment;

  ListBuilder<ReturnRequestProduct>? _products;
  ListBuilder<ReturnRequestProduct> get products =>
      _$this._products ??= ListBuilder<ReturnRequestProduct>();
  set products(ListBuilder<ReturnRequestProduct>? products) =>
      _$this._products = products;

  int? _productsCount;
  int? get productsCount => _$this._productsCount;
  set productsCount(int? productsCount) =>
      _$this._productsCount = productsCount;

  ReturnShipmentBuilder? _shipment;
  ReturnShipmentBuilder get shipment =>
      _$this._shipment ??= ReturnShipmentBuilder();
  set shipment(ReturnShipmentBuilder? shipment) => _$this._shipment = shipment;

  ReturnRequestStatusBuilder? _status;
  ReturnRequestStatusBuilder get status =>
      _$this._status ??= ReturnRequestStatusBuilder();
  set status(ReturnRequestStatusBuilder? status) => _$this._status = status;

  num? _total;
  num? get total => _$this._total;
  set total(num? total) => _$this._total = total;

  String? _totalString;
  String? get totalString => _$this._totalString;
  set totalString(String? totalString) => _$this._totalString = totalString;

  DateTime? _updatedAt;
  DateTime? get updatedAt => _$this._updatedAt;
  set updatedAt(DateTime? updatedAt) => _$this._updatedAt = updatedAt;

  ReturnRequestResponseBuilder() {
    ReturnRequestResponse._defaults(this);
  }

  ReturnRequestResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _address = $v.address.toBuilder();
      _addressId = $v.addressId;
      _createdAt = $v.createdAt;
      _fee = $v.fee?.toBuilder();
      _id = $v.id;
      _orderId = $v.orderId;
      _payment = $v.payment?.toBuilder();
      _products = $v.products.toBuilder();
      _productsCount = $v.productsCount;
      _shipment = $v.shipment?.toBuilder();
      _status = $v.status.toBuilder();
      _total = $v.total;
      _totalString = $v.totalString;
      _updatedAt = $v.updatedAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ReturnRequestResponse other) {
    _$v = other as _$ReturnRequestResponse;
  }

  @override
  void update(void Function(ReturnRequestResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ReturnRequestResponse build() => _build();

  _$ReturnRequestResponse _build() {
    _$ReturnRequestResponse _$result;
    try {
      _$result =
          _$v ??
          _$ReturnRequestResponse._(
            address: address.build(),
            addressId: BuiltValueNullFieldError.checkNotNull(
              addressId,
              r'ReturnRequestResponse',
              'addressId',
            ),
            createdAt: BuiltValueNullFieldError.checkNotNull(
              createdAt,
              r'ReturnRequestResponse',
              'createdAt',
            ),
            fee: _fee?.build(),
            id: BuiltValueNullFieldError.checkNotNull(
              id,
              r'ReturnRequestResponse',
              'id',
            ),
            orderId: BuiltValueNullFieldError.checkNotNull(
              orderId,
              r'ReturnRequestResponse',
              'orderId',
            ),
            payment: _payment?.build(),
            products: products.build(),
            productsCount: BuiltValueNullFieldError.checkNotNull(
              productsCount,
              r'ReturnRequestResponse',
              'productsCount',
            ),
            shipment: _shipment?.build(),
            status: status.build(),
            total: BuiltValueNullFieldError.checkNotNull(
              total,
              r'ReturnRequestResponse',
              'total',
            ),
            totalString: BuiltValueNullFieldError.checkNotNull(
              totalString,
              r'ReturnRequestResponse',
              'totalString',
            ),
            updatedAt: BuiltValueNullFieldError.checkNotNull(
              updatedAt,
              r'ReturnRequestResponse',
              'updatedAt',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'address';
        address.build();

        _$failedField = 'fee';
        _fee?.build();

        _$failedField = 'payment';
        _payment?.build();
        _$failedField = 'products';
        products.build();

        _$failedField = 'shipment';
        _shipment?.build();
        _$failedField = 'status';
        status.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ReturnRequestResponse',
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
