// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Order extends Order {
  @override
  final bool? canCancelSadadBill;
  @override
  final bool? canRequestReturn;
  @override
  final bool codConfirmed;
  @override
  final String code;
  @override
  final OrderConsignee? consignee;
  @override
  final DateTime createdAt;
  @override
  final String currencyCode;
  @override
  final OrderCustomer customer;
  @override
  final bool? hasDifferentConsignee;
  @override
  final int id;
  @override
  final int invoiceNumber;
  @override
  final bool? isGiftOrder;
  @override
  final bool? isGuestCustomer;
  @override
  final bool isOnDemand;
  @override
  final bool isPotentialFraud;
  @override
  final bool? isQuickCheckoutOrder;
  @override
  final bool? isReferralOrder;
  @override
  final bool isResellerTransaction;
  @override
  final String issueDate;
  @override
  final OrderStatus orderStatus;
  @override
  final JsonObject? orderTotal;
  @override
  final String orderTotalString;
  @override
  final String orderUrl;
  @override
  final Payment payment;
  @override
  final String paymentStatus;
  @override
  final BuiltList<OrderProduct>? products;
  @override
  final bool? requiresNationalAddress;
  @override
  final bool requiresShipping;
  @override
  final OrderReturnRequest? returnRequest;
  @override
  final ReverseOrderLabelRequest? reverseOrderLabelRequest;
  @override
  final BuiltList<ReverseOrderLabelRequest>? reverseOrderLabelRequests;
  @override
  final SadadBill? sadadBill;
  @override
  final Shipping shipping;
  @override
  final String? shippingMethodCode;
  @override
  final bool shouldMerchantSetShippingMethod;
  @override
  final String? source_;
  @override
  final String? sourceCode;
  @override
  final int storeId;
  @override
  final String storeName;
  @override
  final String storeUrl;
  @override
  final BuiltList<JsonObject?>? tags;
  @override
  final JsonObject? transactionAmount;
  @override
  final String transactionAmountString;
  @override
  final DateTime updatedAt;

  factory _$Order([void Function(OrderBuilder)? updates]) =>
      (OrderBuilder()..update(updates))._build();

  _$Order._({
    this.canCancelSadadBill,
    this.canRequestReturn,
    required this.codConfirmed,
    required this.code,
    this.consignee,
    required this.createdAt,
    required this.currencyCode,
    required this.customer,
    this.hasDifferentConsignee,
    required this.id,
    required this.invoiceNumber,
    this.isGiftOrder,
    this.isGuestCustomer,
    required this.isOnDemand,
    required this.isPotentialFraud,
    this.isQuickCheckoutOrder,
    this.isReferralOrder,
    required this.isResellerTransaction,
    required this.issueDate,
    required this.orderStatus,
    this.orderTotal,
    required this.orderTotalString,
    required this.orderUrl,
    required this.payment,
    required this.paymentStatus,
    this.products,
    this.requiresNationalAddress,
    required this.requiresShipping,
    this.returnRequest,
    this.reverseOrderLabelRequest,
    this.reverseOrderLabelRequests,
    this.sadadBill,
    required this.shipping,
    this.shippingMethodCode,
    required this.shouldMerchantSetShippingMethod,
    this.source_,
    this.sourceCode,
    required this.storeId,
    required this.storeName,
    required this.storeUrl,
    this.tags,
    this.transactionAmount,
    required this.transactionAmountString,
    required this.updatedAt,
  }) : super._();
  @override
  Order rebuild(void Function(OrderBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  OrderBuilder toBuilder() => OrderBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Order &&
        canCancelSadadBill == other.canCancelSadadBill &&
        canRequestReturn == other.canRequestReturn &&
        codConfirmed == other.codConfirmed &&
        code == other.code &&
        consignee == other.consignee &&
        createdAt == other.createdAt &&
        currencyCode == other.currencyCode &&
        customer == other.customer &&
        hasDifferentConsignee == other.hasDifferentConsignee &&
        id == other.id &&
        invoiceNumber == other.invoiceNumber &&
        isGiftOrder == other.isGiftOrder &&
        isGuestCustomer == other.isGuestCustomer &&
        isOnDemand == other.isOnDemand &&
        isPotentialFraud == other.isPotentialFraud &&
        isQuickCheckoutOrder == other.isQuickCheckoutOrder &&
        isReferralOrder == other.isReferralOrder &&
        isResellerTransaction == other.isResellerTransaction &&
        issueDate == other.issueDate &&
        orderStatus == other.orderStatus &&
        orderTotal == other.orderTotal &&
        orderTotalString == other.orderTotalString &&
        orderUrl == other.orderUrl &&
        payment == other.payment &&
        paymentStatus == other.paymentStatus &&
        products == other.products &&
        requiresNationalAddress == other.requiresNationalAddress &&
        requiresShipping == other.requiresShipping &&
        returnRequest == other.returnRequest &&
        reverseOrderLabelRequest == other.reverseOrderLabelRequest &&
        reverseOrderLabelRequests == other.reverseOrderLabelRequests &&
        sadadBill == other.sadadBill &&
        shipping == other.shipping &&
        shippingMethodCode == other.shippingMethodCode &&
        shouldMerchantSetShippingMethod ==
            other.shouldMerchantSetShippingMethod &&
        source_ == other.source_ &&
        sourceCode == other.sourceCode &&
        storeId == other.storeId &&
        storeName == other.storeName &&
        storeUrl == other.storeUrl &&
        tags == other.tags &&
        transactionAmount == other.transactionAmount &&
        transactionAmountString == other.transactionAmountString &&
        updatedAt == other.updatedAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, canCancelSadadBill.hashCode);
    _$hash = $jc(_$hash, canRequestReturn.hashCode);
    _$hash = $jc(_$hash, codConfirmed.hashCode);
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, consignee.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, currencyCode.hashCode);
    _$hash = $jc(_$hash, customer.hashCode);
    _$hash = $jc(_$hash, hasDifferentConsignee.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, invoiceNumber.hashCode);
    _$hash = $jc(_$hash, isGiftOrder.hashCode);
    _$hash = $jc(_$hash, isGuestCustomer.hashCode);
    _$hash = $jc(_$hash, isOnDemand.hashCode);
    _$hash = $jc(_$hash, isPotentialFraud.hashCode);
    _$hash = $jc(_$hash, isQuickCheckoutOrder.hashCode);
    _$hash = $jc(_$hash, isReferralOrder.hashCode);
    _$hash = $jc(_$hash, isResellerTransaction.hashCode);
    _$hash = $jc(_$hash, issueDate.hashCode);
    _$hash = $jc(_$hash, orderStatus.hashCode);
    _$hash = $jc(_$hash, orderTotal.hashCode);
    _$hash = $jc(_$hash, orderTotalString.hashCode);
    _$hash = $jc(_$hash, orderUrl.hashCode);
    _$hash = $jc(_$hash, payment.hashCode);
    _$hash = $jc(_$hash, paymentStatus.hashCode);
    _$hash = $jc(_$hash, products.hashCode);
    _$hash = $jc(_$hash, requiresNationalAddress.hashCode);
    _$hash = $jc(_$hash, requiresShipping.hashCode);
    _$hash = $jc(_$hash, returnRequest.hashCode);
    _$hash = $jc(_$hash, reverseOrderLabelRequest.hashCode);
    _$hash = $jc(_$hash, reverseOrderLabelRequests.hashCode);
    _$hash = $jc(_$hash, sadadBill.hashCode);
    _$hash = $jc(_$hash, shipping.hashCode);
    _$hash = $jc(_$hash, shippingMethodCode.hashCode);
    _$hash = $jc(_$hash, shouldMerchantSetShippingMethod.hashCode);
    _$hash = $jc(_$hash, source_.hashCode);
    _$hash = $jc(_$hash, sourceCode.hashCode);
    _$hash = $jc(_$hash, storeId.hashCode);
    _$hash = $jc(_$hash, storeName.hashCode);
    _$hash = $jc(_$hash, storeUrl.hashCode);
    _$hash = $jc(_$hash, tags.hashCode);
    _$hash = $jc(_$hash, transactionAmount.hashCode);
    _$hash = $jc(_$hash, transactionAmountString.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Order')
          ..add('canCancelSadadBill', canCancelSadadBill)
          ..add('canRequestReturn', canRequestReturn)
          ..add('codConfirmed', codConfirmed)
          ..add('code', code)
          ..add('consignee', consignee)
          ..add('createdAt', createdAt)
          ..add('currencyCode', currencyCode)
          ..add('customer', customer)
          ..add('hasDifferentConsignee', hasDifferentConsignee)
          ..add('id', id)
          ..add('invoiceNumber', invoiceNumber)
          ..add('isGiftOrder', isGiftOrder)
          ..add('isGuestCustomer', isGuestCustomer)
          ..add('isOnDemand', isOnDemand)
          ..add('isPotentialFraud', isPotentialFraud)
          ..add('isQuickCheckoutOrder', isQuickCheckoutOrder)
          ..add('isReferralOrder', isReferralOrder)
          ..add('isResellerTransaction', isResellerTransaction)
          ..add('issueDate', issueDate)
          ..add('orderStatus', orderStatus)
          ..add('orderTotal', orderTotal)
          ..add('orderTotalString', orderTotalString)
          ..add('orderUrl', orderUrl)
          ..add('payment', payment)
          ..add('paymentStatus', paymentStatus)
          ..add('products', products)
          ..add('requiresNationalAddress', requiresNationalAddress)
          ..add('requiresShipping', requiresShipping)
          ..add('returnRequest', returnRequest)
          ..add('reverseOrderLabelRequest', reverseOrderLabelRequest)
          ..add('reverseOrderLabelRequests', reverseOrderLabelRequests)
          ..add('sadadBill', sadadBill)
          ..add('shipping', shipping)
          ..add('shippingMethodCode', shippingMethodCode)
          ..add(
            'shouldMerchantSetShippingMethod',
            shouldMerchantSetShippingMethod,
          )
          ..add('source_', source_)
          ..add('sourceCode', sourceCode)
          ..add('storeId', storeId)
          ..add('storeName', storeName)
          ..add('storeUrl', storeUrl)
          ..add('tags', tags)
          ..add('transactionAmount', transactionAmount)
          ..add('transactionAmountString', transactionAmountString)
          ..add('updatedAt', updatedAt))
        .toString();
  }
}

class OrderBuilder implements Builder<Order, OrderBuilder> {
  _$Order? _$v;

  bool? _canCancelSadadBill;
  bool? get canCancelSadadBill => _$this._canCancelSadadBill;
  set canCancelSadadBill(bool? canCancelSadadBill) =>
      _$this._canCancelSadadBill = canCancelSadadBill;

  bool? _canRequestReturn;
  bool? get canRequestReturn => _$this._canRequestReturn;
  set canRequestReturn(bool? canRequestReturn) =>
      _$this._canRequestReturn = canRequestReturn;

  bool? _codConfirmed;
  bool? get codConfirmed => _$this._codConfirmed;
  set codConfirmed(bool? codConfirmed) => _$this._codConfirmed = codConfirmed;

  String? _code;
  String? get code => _$this._code;
  set code(String? code) => _$this._code = code;

  OrderConsigneeBuilder? _consignee;
  OrderConsigneeBuilder get consignee =>
      _$this._consignee ??= OrderConsigneeBuilder();
  set consignee(OrderConsigneeBuilder? consignee) =>
      _$this._consignee = consignee;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  String? _currencyCode;
  String? get currencyCode => _$this._currencyCode;
  set currencyCode(String? currencyCode) => _$this._currencyCode = currencyCode;

  OrderCustomerBuilder? _customer;
  OrderCustomerBuilder get customer =>
      _$this._customer ??= OrderCustomerBuilder();
  set customer(OrderCustomerBuilder? customer) => _$this._customer = customer;

  bool? _hasDifferentConsignee;
  bool? get hasDifferentConsignee => _$this._hasDifferentConsignee;
  set hasDifferentConsignee(bool? hasDifferentConsignee) =>
      _$this._hasDifferentConsignee = hasDifferentConsignee;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  int? _invoiceNumber;
  int? get invoiceNumber => _$this._invoiceNumber;
  set invoiceNumber(int? invoiceNumber) =>
      _$this._invoiceNumber = invoiceNumber;

  bool? _isGiftOrder;
  bool? get isGiftOrder => _$this._isGiftOrder;
  set isGiftOrder(bool? isGiftOrder) => _$this._isGiftOrder = isGiftOrder;

  bool? _isGuestCustomer;
  bool? get isGuestCustomer => _$this._isGuestCustomer;
  set isGuestCustomer(bool? isGuestCustomer) =>
      _$this._isGuestCustomer = isGuestCustomer;

  bool? _isOnDemand;
  bool? get isOnDemand => _$this._isOnDemand;
  set isOnDemand(bool? isOnDemand) => _$this._isOnDemand = isOnDemand;

  bool? _isPotentialFraud;
  bool? get isPotentialFraud => _$this._isPotentialFraud;
  set isPotentialFraud(bool? isPotentialFraud) =>
      _$this._isPotentialFraud = isPotentialFraud;

  bool? _isQuickCheckoutOrder;
  bool? get isQuickCheckoutOrder => _$this._isQuickCheckoutOrder;
  set isQuickCheckoutOrder(bool? isQuickCheckoutOrder) =>
      _$this._isQuickCheckoutOrder = isQuickCheckoutOrder;

  bool? _isReferralOrder;
  bool? get isReferralOrder => _$this._isReferralOrder;
  set isReferralOrder(bool? isReferralOrder) =>
      _$this._isReferralOrder = isReferralOrder;

  bool? _isResellerTransaction;
  bool? get isResellerTransaction => _$this._isResellerTransaction;
  set isResellerTransaction(bool? isResellerTransaction) =>
      _$this._isResellerTransaction = isResellerTransaction;

  String? _issueDate;
  String? get issueDate => _$this._issueDate;
  set issueDate(String? issueDate) => _$this._issueDate = issueDate;

  OrderStatusBuilder? _orderStatus;
  OrderStatusBuilder get orderStatus =>
      _$this._orderStatus ??= OrderStatusBuilder();
  set orderStatus(OrderStatusBuilder? orderStatus) =>
      _$this._orderStatus = orderStatus;

  JsonObject? _orderTotal;
  JsonObject? get orderTotal => _$this._orderTotal;
  set orderTotal(JsonObject? orderTotal) => _$this._orderTotal = orderTotal;

  String? _orderTotalString;
  String? get orderTotalString => _$this._orderTotalString;
  set orderTotalString(String? orderTotalString) =>
      _$this._orderTotalString = orderTotalString;

  String? _orderUrl;
  String? get orderUrl => _$this._orderUrl;
  set orderUrl(String? orderUrl) => _$this._orderUrl = orderUrl;

  PaymentBuilder? _payment;
  PaymentBuilder get payment => _$this._payment ??= PaymentBuilder();
  set payment(PaymentBuilder? payment) => _$this._payment = payment;

  String? _paymentStatus;
  String? get paymentStatus => _$this._paymentStatus;
  set paymentStatus(String? paymentStatus) =>
      _$this._paymentStatus = paymentStatus;

  ListBuilder<OrderProduct>? _products;
  ListBuilder<OrderProduct> get products =>
      _$this._products ??= ListBuilder<OrderProduct>();
  set products(ListBuilder<OrderProduct>? products) =>
      _$this._products = products;

  bool? _requiresNationalAddress;
  bool? get requiresNationalAddress => _$this._requiresNationalAddress;
  set requiresNationalAddress(bool? requiresNationalAddress) =>
      _$this._requiresNationalAddress = requiresNationalAddress;

  bool? _requiresShipping;
  bool? get requiresShipping => _$this._requiresShipping;
  set requiresShipping(bool? requiresShipping) =>
      _$this._requiresShipping = requiresShipping;

  OrderReturnRequestBuilder? _returnRequest;
  OrderReturnRequestBuilder get returnRequest =>
      _$this._returnRequest ??= OrderReturnRequestBuilder();
  set returnRequest(OrderReturnRequestBuilder? returnRequest) =>
      _$this._returnRequest = returnRequest;

  ReverseOrderLabelRequestBuilder? _reverseOrderLabelRequest;
  ReverseOrderLabelRequestBuilder get reverseOrderLabelRequest =>
      _$this._reverseOrderLabelRequest ??= ReverseOrderLabelRequestBuilder();
  set reverseOrderLabelRequest(
    ReverseOrderLabelRequestBuilder? reverseOrderLabelRequest,
  ) => _$this._reverseOrderLabelRequest = reverseOrderLabelRequest;

  ListBuilder<ReverseOrderLabelRequest>? _reverseOrderLabelRequests;
  ListBuilder<ReverseOrderLabelRequest> get reverseOrderLabelRequests =>
      _$this._reverseOrderLabelRequests ??=
          ListBuilder<ReverseOrderLabelRequest>();
  set reverseOrderLabelRequests(
    ListBuilder<ReverseOrderLabelRequest>? reverseOrderLabelRequests,
  ) => _$this._reverseOrderLabelRequests = reverseOrderLabelRequests;

  SadadBillBuilder? _sadadBill;
  SadadBillBuilder get sadadBill => _$this._sadadBill ??= SadadBillBuilder();
  set sadadBill(SadadBillBuilder? sadadBill) => _$this._sadadBill = sadadBill;

  ShippingBuilder? _shipping;
  ShippingBuilder get shipping => _$this._shipping ??= ShippingBuilder();
  set shipping(ShippingBuilder? shipping) => _$this._shipping = shipping;

  String? _shippingMethodCode;
  String? get shippingMethodCode => _$this._shippingMethodCode;
  set shippingMethodCode(String? shippingMethodCode) =>
      _$this._shippingMethodCode = shippingMethodCode;

  bool? _shouldMerchantSetShippingMethod;
  bool? get shouldMerchantSetShippingMethod =>
      _$this._shouldMerchantSetShippingMethod;
  set shouldMerchantSetShippingMethod(bool? shouldMerchantSetShippingMethod) =>
      _$this._shouldMerchantSetShippingMethod = shouldMerchantSetShippingMethod;

  String? _source_;
  String? get source_ => _$this._source_;
  set source_(String? source_) => _$this._source_ = source_;

  String? _sourceCode;
  String? get sourceCode => _$this._sourceCode;
  set sourceCode(String? sourceCode) => _$this._sourceCode = sourceCode;

  int? _storeId;
  int? get storeId => _$this._storeId;
  set storeId(int? storeId) => _$this._storeId = storeId;

  String? _storeName;
  String? get storeName => _$this._storeName;
  set storeName(String? storeName) => _$this._storeName = storeName;

  String? _storeUrl;
  String? get storeUrl => _$this._storeUrl;
  set storeUrl(String? storeUrl) => _$this._storeUrl = storeUrl;

  ListBuilder<JsonObject?>? _tags;
  ListBuilder<JsonObject?> get tags =>
      _$this._tags ??= ListBuilder<JsonObject?>();
  set tags(ListBuilder<JsonObject?>? tags) => _$this._tags = tags;

  JsonObject? _transactionAmount;
  JsonObject? get transactionAmount => _$this._transactionAmount;
  set transactionAmount(JsonObject? transactionAmount) =>
      _$this._transactionAmount = transactionAmount;

  String? _transactionAmountString;
  String? get transactionAmountString => _$this._transactionAmountString;
  set transactionAmountString(String? transactionAmountString) =>
      _$this._transactionAmountString = transactionAmountString;

  DateTime? _updatedAt;
  DateTime? get updatedAt => _$this._updatedAt;
  set updatedAt(DateTime? updatedAt) => _$this._updatedAt = updatedAt;

  OrderBuilder() {
    Order._defaults(this);
  }

  OrderBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _canCancelSadadBill = $v.canCancelSadadBill;
      _canRequestReturn = $v.canRequestReturn;
      _codConfirmed = $v.codConfirmed;
      _code = $v.code;
      _consignee = $v.consignee?.toBuilder();
      _createdAt = $v.createdAt;
      _currencyCode = $v.currencyCode;
      _customer = $v.customer.toBuilder();
      _hasDifferentConsignee = $v.hasDifferentConsignee;
      _id = $v.id;
      _invoiceNumber = $v.invoiceNumber;
      _isGiftOrder = $v.isGiftOrder;
      _isGuestCustomer = $v.isGuestCustomer;
      _isOnDemand = $v.isOnDemand;
      _isPotentialFraud = $v.isPotentialFraud;
      _isQuickCheckoutOrder = $v.isQuickCheckoutOrder;
      _isReferralOrder = $v.isReferralOrder;
      _isResellerTransaction = $v.isResellerTransaction;
      _issueDate = $v.issueDate;
      _orderStatus = $v.orderStatus.toBuilder();
      _orderTotal = $v.orderTotal;
      _orderTotalString = $v.orderTotalString;
      _orderUrl = $v.orderUrl;
      _payment = $v.payment.toBuilder();
      _paymentStatus = $v.paymentStatus;
      _products = $v.products?.toBuilder();
      _requiresNationalAddress = $v.requiresNationalAddress;
      _requiresShipping = $v.requiresShipping;
      _returnRequest = $v.returnRequest?.toBuilder();
      _reverseOrderLabelRequest = $v.reverseOrderLabelRequest?.toBuilder();
      _reverseOrderLabelRequests = $v.reverseOrderLabelRequests?.toBuilder();
      _sadadBill = $v.sadadBill?.toBuilder();
      _shipping = $v.shipping.toBuilder();
      _shippingMethodCode = $v.shippingMethodCode;
      _shouldMerchantSetShippingMethod = $v.shouldMerchantSetShippingMethod;
      _source_ = $v.source_;
      _sourceCode = $v.sourceCode;
      _storeId = $v.storeId;
      _storeName = $v.storeName;
      _storeUrl = $v.storeUrl;
      _tags = $v.tags?.toBuilder();
      _transactionAmount = $v.transactionAmount;
      _transactionAmountString = $v.transactionAmountString;
      _updatedAt = $v.updatedAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Order other) {
    _$v = other as _$Order;
  }

  @override
  void update(void Function(OrderBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Order build() => _build();

  _$Order _build() {
    _$Order _$result;
    try {
      _$result =
          _$v ??
          _$Order._(
            canCancelSadadBill: canCancelSadadBill,
            canRequestReturn: canRequestReturn,
            codConfirmed: BuiltValueNullFieldError.checkNotNull(
              codConfirmed,
              r'Order',
              'codConfirmed',
            ),
            code: BuiltValueNullFieldError.checkNotNull(code, r'Order', 'code'),
            consignee: _consignee?.build(),
            createdAt: BuiltValueNullFieldError.checkNotNull(
              createdAt,
              r'Order',
              'createdAt',
            ),
            currencyCode: BuiltValueNullFieldError.checkNotNull(
              currencyCode,
              r'Order',
              'currencyCode',
            ),
            customer: customer.build(),
            hasDifferentConsignee: hasDifferentConsignee,
            id: BuiltValueNullFieldError.checkNotNull(id, r'Order', 'id'),
            invoiceNumber: BuiltValueNullFieldError.checkNotNull(
              invoiceNumber,
              r'Order',
              'invoiceNumber',
            ),
            isGiftOrder: isGiftOrder,
            isGuestCustomer: isGuestCustomer,
            isOnDemand: BuiltValueNullFieldError.checkNotNull(
              isOnDemand,
              r'Order',
              'isOnDemand',
            ),
            isPotentialFraud: BuiltValueNullFieldError.checkNotNull(
              isPotentialFraud,
              r'Order',
              'isPotentialFraud',
            ),
            isQuickCheckoutOrder: isQuickCheckoutOrder,
            isReferralOrder: isReferralOrder,
            isResellerTransaction: BuiltValueNullFieldError.checkNotNull(
              isResellerTransaction,
              r'Order',
              'isResellerTransaction',
            ),
            issueDate: BuiltValueNullFieldError.checkNotNull(
              issueDate,
              r'Order',
              'issueDate',
            ),
            orderStatus: orderStatus.build(),
            orderTotal: orderTotal,
            orderTotalString: BuiltValueNullFieldError.checkNotNull(
              orderTotalString,
              r'Order',
              'orderTotalString',
            ),
            orderUrl: BuiltValueNullFieldError.checkNotNull(
              orderUrl,
              r'Order',
              'orderUrl',
            ),
            payment: payment.build(),
            paymentStatus: BuiltValueNullFieldError.checkNotNull(
              paymentStatus,
              r'Order',
              'paymentStatus',
            ),
            products: _products?.build(),
            requiresNationalAddress: requiresNationalAddress,
            requiresShipping: BuiltValueNullFieldError.checkNotNull(
              requiresShipping,
              r'Order',
              'requiresShipping',
            ),
            returnRequest: _returnRequest?.build(),
            reverseOrderLabelRequest: _reverseOrderLabelRequest?.build(),
            reverseOrderLabelRequests: _reverseOrderLabelRequests?.build(),
            sadadBill: _sadadBill?.build(),
            shipping: shipping.build(),
            shippingMethodCode: shippingMethodCode,
            shouldMerchantSetShippingMethod:
                BuiltValueNullFieldError.checkNotNull(
                  shouldMerchantSetShippingMethod,
                  r'Order',
                  'shouldMerchantSetShippingMethod',
                ),
            source_: source_,
            sourceCode: sourceCode,
            storeId: BuiltValueNullFieldError.checkNotNull(
              storeId,
              r'Order',
              'storeId',
            ),
            storeName: BuiltValueNullFieldError.checkNotNull(
              storeName,
              r'Order',
              'storeName',
            ),
            storeUrl: BuiltValueNullFieldError.checkNotNull(
              storeUrl,
              r'Order',
              'storeUrl',
            ),
            tags: _tags?.build(),
            transactionAmount: transactionAmount,
            transactionAmountString: BuiltValueNullFieldError.checkNotNull(
              transactionAmountString,
              r'Order',
              'transactionAmountString',
            ),
            updatedAt: BuiltValueNullFieldError.checkNotNull(
              updatedAt,
              r'Order',
              'updatedAt',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'consignee';
        _consignee?.build();

        _$failedField = 'customer';
        customer.build();

        _$failedField = 'orderStatus';
        orderStatus.build();

        _$failedField = 'payment';
        payment.build();

        _$failedField = 'products';
        _products?.build();

        _$failedField = 'returnRequest';
        _returnRequest?.build();
        _$failedField = 'reverseOrderLabelRequest';
        _reverseOrderLabelRequest?.build();
        _$failedField = 'reverseOrderLabelRequests';
        _reverseOrderLabelRequests?.build();
        _$failedField = 'sadadBill';
        _sadadBill?.build();
        _$failedField = 'shipping';
        shipping.build();

        _$failedField = 'tags';
        _tags?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(r'Order', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
