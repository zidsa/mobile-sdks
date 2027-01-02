// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Cart extends Cart {
  @override
  final String? basketUrl;
  @override
  final BuiltList<CartBundleOffer>? bundleOffers;
  @override
  final CheckoutRestrictions? checkoutRestrictions;
  @override
  final CartCoupon? complimentCoupon;
  @override
  final CartCoupon? coupon;
  @override
  final String? couponErrorMessage;
  @override
  final DateTime? createdAt;
  @override
  final CartCurrency? currency;
  @override
  final JsonObject? customer;
  @override
  final BuiltList<DiscountRule>? discountRules;
  @override
  final FreeShippingDiscountRule freeShippingRule;
  @override
  final JsonObject? giftCardDetails;
  @override
  final bool hasBundleOffer;
  @override
  final String? id;
  @override
  final bool? isReserved;
  @override
  final BuiltMap<String, JsonObject?>? loyaltyAppliedRedemptionMethod;
  @override
  final JsonObject? paymentMethod;
  @override
  final String? phase;
  @override
  final BuiltList<CartProduct>? products;
  @override
  final int? productsCount;
  @override
  final num? productsSubtotal;
  @override
  final num? productsWeight;
  @override
  final BuiltList<BuiltMap<String, JsonObject?>>? progressMeters;
  @override
  final bool? requiredCustomerEmail;
  @override
  final bool? requiresShipping;
  @override
  final BuiltMap<String, JsonObject?>? serviceFeeConfig;
  @override
  final String? sessionId;
  @override
  final JsonObject? shippingAddress;
  @override
  final JsonObject? shippingMethod;
  @override
  final bool? skipAddress;
  @override
  final CartTotals? total;
  @override
  final num totalValue;
  @override
  final BuiltList<CartTotals>? totals;

  factory _$Cart([void Function(CartBuilder)? updates]) =>
      (CartBuilder()..update(updates))._build();

  _$Cart._({
    this.basketUrl,
    this.bundleOffers,
    this.checkoutRestrictions,
    this.complimentCoupon,
    this.coupon,
    this.couponErrorMessage,
    this.createdAt,
    this.currency,
    this.customer,
    this.discountRules,
    required this.freeShippingRule,
    this.giftCardDetails,
    required this.hasBundleOffer,
    this.id,
    this.isReserved,
    this.loyaltyAppliedRedemptionMethod,
    this.paymentMethod,
    this.phase,
    this.products,
    this.productsCount,
    this.productsSubtotal,
    this.productsWeight,
    this.progressMeters,
    this.requiredCustomerEmail,
    this.requiresShipping,
    this.serviceFeeConfig,
    this.sessionId,
    this.shippingAddress,
    this.shippingMethod,
    this.skipAddress,
    this.total,
    required this.totalValue,
    this.totals,
  }) : super._();
  @override
  Cart rebuild(void Function(CartBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CartBuilder toBuilder() => CartBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Cart &&
        basketUrl == other.basketUrl &&
        bundleOffers == other.bundleOffers &&
        checkoutRestrictions == other.checkoutRestrictions &&
        complimentCoupon == other.complimentCoupon &&
        coupon == other.coupon &&
        couponErrorMessage == other.couponErrorMessage &&
        createdAt == other.createdAt &&
        currency == other.currency &&
        customer == other.customer &&
        discountRules == other.discountRules &&
        freeShippingRule == other.freeShippingRule &&
        giftCardDetails == other.giftCardDetails &&
        hasBundleOffer == other.hasBundleOffer &&
        id == other.id &&
        isReserved == other.isReserved &&
        loyaltyAppliedRedemptionMethod ==
            other.loyaltyAppliedRedemptionMethod &&
        paymentMethod == other.paymentMethod &&
        phase == other.phase &&
        products == other.products &&
        productsCount == other.productsCount &&
        productsSubtotal == other.productsSubtotal &&
        productsWeight == other.productsWeight &&
        progressMeters == other.progressMeters &&
        requiredCustomerEmail == other.requiredCustomerEmail &&
        requiresShipping == other.requiresShipping &&
        serviceFeeConfig == other.serviceFeeConfig &&
        sessionId == other.sessionId &&
        shippingAddress == other.shippingAddress &&
        shippingMethod == other.shippingMethod &&
        skipAddress == other.skipAddress &&
        total == other.total &&
        totalValue == other.totalValue &&
        totals == other.totals;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, basketUrl.hashCode);
    _$hash = $jc(_$hash, bundleOffers.hashCode);
    _$hash = $jc(_$hash, checkoutRestrictions.hashCode);
    _$hash = $jc(_$hash, complimentCoupon.hashCode);
    _$hash = $jc(_$hash, coupon.hashCode);
    _$hash = $jc(_$hash, couponErrorMessage.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, currency.hashCode);
    _$hash = $jc(_$hash, customer.hashCode);
    _$hash = $jc(_$hash, discountRules.hashCode);
    _$hash = $jc(_$hash, freeShippingRule.hashCode);
    _$hash = $jc(_$hash, giftCardDetails.hashCode);
    _$hash = $jc(_$hash, hasBundleOffer.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, isReserved.hashCode);
    _$hash = $jc(_$hash, loyaltyAppliedRedemptionMethod.hashCode);
    _$hash = $jc(_$hash, paymentMethod.hashCode);
    _$hash = $jc(_$hash, phase.hashCode);
    _$hash = $jc(_$hash, products.hashCode);
    _$hash = $jc(_$hash, productsCount.hashCode);
    _$hash = $jc(_$hash, productsSubtotal.hashCode);
    _$hash = $jc(_$hash, productsWeight.hashCode);
    _$hash = $jc(_$hash, progressMeters.hashCode);
    _$hash = $jc(_$hash, requiredCustomerEmail.hashCode);
    _$hash = $jc(_$hash, requiresShipping.hashCode);
    _$hash = $jc(_$hash, serviceFeeConfig.hashCode);
    _$hash = $jc(_$hash, sessionId.hashCode);
    _$hash = $jc(_$hash, shippingAddress.hashCode);
    _$hash = $jc(_$hash, shippingMethod.hashCode);
    _$hash = $jc(_$hash, skipAddress.hashCode);
    _$hash = $jc(_$hash, total.hashCode);
    _$hash = $jc(_$hash, totalValue.hashCode);
    _$hash = $jc(_$hash, totals.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Cart')
          ..add('basketUrl', basketUrl)
          ..add('bundleOffers', bundleOffers)
          ..add('checkoutRestrictions', checkoutRestrictions)
          ..add('complimentCoupon', complimentCoupon)
          ..add('coupon', coupon)
          ..add('couponErrorMessage', couponErrorMessage)
          ..add('createdAt', createdAt)
          ..add('currency', currency)
          ..add('customer', customer)
          ..add('discountRules', discountRules)
          ..add('freeShippingRule', freeShippingRule)
          ..add('giftCardDetails', giftCardDetails)
          ..add('hasBundleOffer', hasBundleOffer)
          ..add('id', id)
          ..add('isReserved', isReserved)
          ..add(
            'loyaltyAppliedRedemptionMethod',
            loyaltyAppliedRedemptionMethod,
          )
          ..add('paymentMethod', paymentMethod)
          ..add('phase', phase)
          ..add('products', products)
          ..add('productsCount', productsCount)
          ..add('productsSubtotal', productsSubtotal)
          ..add('productsWeight', productsWeight)
          ..add('progressMeters', progressMeters)
          ..add('requiredCustomerEmail', requiredCustomerEmail)
          ..add('requiresShipping', requiresShipping)
          ..add('serviceFeeConfig', serviceFeeConfig)
          ..add('sessionId', sessionId)
          ..add('shippingAddress', shippingAddress)
          ..add('shippingMethod', shippingMethod)
          ..add('skipAddress', skipAddress)
          ..add('total', total)
          ..add('totalValue', totalValue)
          ..add('totals', totals))
        .toString();
  }
}

class CartBuilder implements Builder<Cart, CartBuilder> {
  _$Cart? _$v;

  String? _basketUrl;
  String? get basketUrl => _$this._basketUrl;
  set basketUrl(String? basketUrl) => _$this._basketUrl = basketUrl;

  ListBuilder<CartBundleOffer>? _bundleOffers;
  ListBuilder<CartBundleOffer> get bundleOffers =>
      _$this._bundleOffers ??= ListBuilder<CartBundleOffer>();
  set bundleOffers(ListBuilder<CartBundleOffer>? bundleOffers) =>
      _$this._bundleOffers = bundleOffers;

  CheckoutRestrictionsBuilder? _checkoutRestrictions;
  CheckoutRestrictionsBuilder get checkoutRestrictions =>
      _$this._checkoutRestrictions ??= CheckoutRestrictionsBuilder();
  set checkoutRestrictions(CheckoutRestrictionsBuilder? checkoutRestrictions) =>
      _$this._checkoutRestrictions = checkoutRestrictions;

  CartCouponBuilder? _complimentCoupon;
  CartCouponBuilder get complimentCoupon =>
      _$this._complimentCoupon ??= CartCouponBuilder();
  set complimentCoupon(CartCouponBuilder? complimentCoupon) =>
      _$this._complimentCoupon = complimentCoupon;

  CartCouponBuilder? _coupon;
  CartCouponBuilder get coupon => _$this._coupon ??= CartCouponBuilder();
  set coupon(CartCouponBuilder? coupon) => _$this._coupon = coupon;

  String? _couponErrorMessage;
  String? get couponErrorMessage => _$this._couponErrorMessage;
  set couponErrorMessage(String? couponErrorMessage) =>
      _$this._couponErrorMessage = couponErrorMessage;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  CartCurrencyBuilder? _currency;
  CartCurrencyBuilder get currency =>
      _$this._currency ??= CartCurrencyBuilder();
  set currency(CartCurrencyBuilder? currency) => _$this._currency = currency;

  JsonObject? _customer;
  JsonObject? get customer => _$this._customer;
  set customer(JsonObject? customer) => _$this._customer = customer;

  ListBuilder<DiscountRule>? _discountRules;
  ListBuilder<DiscountRule> get discountRules =>
      _$this._discountRules ??= ListBuilder<DiscountRule>();
  set discountRules(ListBuilder<DiscountRule>? discountRules) =>
      _$this._discountRules = discountRules;

  FreeShippingDiscountRuleBuilder? _freeShippingRule;
  FreeShippingDiscountRuleBuilder get freeShippingRule =>
      _$this._freeShippingRule ??= FreeShippingDiscountRuleBuilder();
  set freeShippingRule(FreeShippingDiscountRuleBuilder? freeShippingRule) =>
      _$this._freeShippingRule = freeShippingRule;

  JsonObject? _giftCardDetails;
  JsonObject? get giftCardDetails => _$this._giftCardDetails;
  set giftCardDetails(JsonObject? giftCardDetails) =>
      _$this._giftCardDetails = giftCardDetails;

  bool? _hasBundleOffer;
  bool? get hasBundleOffer => _$this._hasBundleOffer;
  set hasBundleOffer(bool? hasBundleOffer) =>
      _$this._hasBundleOffer = hasBundleOffer;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  bool? _isReserved;
  bool? get isReserved => _$this._isReserved;
  set isReserved(bool? isReserved) => _$this._isReserved = isReserved;

  MapBuilder<String, JsonObject?>? _loyaltyAppliedRedemptionMethod;
  MapBuilder<String, JsonObject?> get loyaltyAppliedRedemptionMethod =>
      _$this._loyaltyAppliedRedemptionMethod ??=
          MapBuilder<String, JsonObject?>();
  set loyaltyAppliedRedemptionMethod(
    MapBuilder<String, JsonObject?>? loyaltyAppliedRedemptionMethod,
  ) => _$this._loyaltyAppliedRedemptionMethod = loyaltyAppliedRedemptionMethod;

  JsonObject? _paymentMethod;
  JsonObject? get paymentMethod => _$this._paymentMethod;
  set paymentMethod(JsonObject? paymentMethod) =>
      _$this._paymentMethod = paymentMethod;

  String? _phase;
  String? get phase => _$this._phase;
  set phase(String? phase) => _$this._phase = phase;

  ListBuilder<CartProduct>? _products;
  ListBuilder<CartProduct> get products =>
      _$this._products ??= ListBuilder<CartProduct>();
  set products(ListBuilder<CartProduct>? products) =>
      _$this._products = products;

  int? _productsCount;
  int? get productsCount => _$this._productsCount;
  set productsCount(int? productsCount) =>
      _$this._productsCount = productsCount;

  num? _productsSubtotal;
  num? get productsSubtotal => _$this._productsSubtotal;
  set productsSubtotal(num? productsSubtotal) =>
      _$this._productsSubtotal = productsSubtotal;

  num? _productsWeight;
  num? get productsWeight => _$this._productsWeight;
  set productsWeight(num? productsWeight) =>
      _$this._productsWeight = productsWeight;

  ListBuilder<BuiltMap<String, JsonObject?>>? _progressMeters;
  ListBuilder<BuiltMap<String, JsonObject?>> get progressMeters =>
      _$this._progressMeters ??= ListBuilder<BuiltMap<String, JsonObject?>>();
  set progressMeters(
    ListBuilder<BuiltMap<String, JsonObject?>>? progressMeters,
  ) => _$this._progressMeters = progressMeters;

  bool? _requiredCustomerEmail;
  bool? get requiredCustomerEmail => _$this._requiredCustomerEmail;
  set requiredCustomerEmail(bool? requiredCustomerEmail) =>
      _$this._requiredCustomerEmail = requiredCustomerEmail;

  bool? _requiresShipping;
  bool? get requiresShipping => _$this._requiresShipping;
  set requiresShipping(bool? requiresShipping) =>
      _$this._requiresShipping = requiresShipping;

  MapBuilder<String, JsonObject?>? _serviceFeeConfig;
  MapBuilder<String, JsonObject?> get serviceFeeConfig =>
      _$this._serviceFeeConfig ??= MapBuilder<String, JsonObject?>();
  set serviceFeeConfig(MapBuilder<String, JsonObject?>? serviceFeeConfig) =>
      _$this._serviceFeeConfig = serviceFeeConfig;

  String? _sessionId;
  String? get sessionId => _$this._sessionId;
  set sessionId(String? sessionId) => _$this._sessionId = sessionId;

  JsonObject? _shippingAddress;
  JsonObject? get shippingAddress => _$this._shippingAddress;
  set shippingAddress(JsonObject? shippingAddress) =>
      _$this._shippingAddress = shippingAddress;

  JsonObject? _shippingMethod;
  JsonObject? get shippingMethod => _$this._shippingMethod;
  set shippingMethod(JsonObject? shippingMethod) =>
      _$this._shippingMethod = shippingMethod;

  bool? _skipAddress;
  bool? get skipAddress => _$this._skipAddress;
  set skipAddress(bool? skipAddress) => _$this._skipAddress = skipAddress;

  CartTotalsBuilder? _total;
  CartTotalsBuilder get total => _$this._total ??= CartTotalsBuilder();
  set total(CartTotalsBuilder? total) => _$this._total = total;

  num? _totalValue;
  num? get totalValue => _$this._totalValue;
  set totalValue(num? totalValue) => _$this._totalValue = totalValue;

  ListBuilder<CartTotals>? _totals;
  ListBuilder<CartTotals> get totals =>
      _$this._totals ??= ListBuilder<CartTotals>();
  set totals(ListBuilder<CartTotals>? totals) => _$this._totals = totals;

  CartBuilder() {
    Cart._defaults(this);
  }

  CartBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _basketUrl = $v.basketUrl;
      _bundleOffers = $v.bundleOffers?.toBuilder();
      _checkoutRestrictions = $v.checkoutRestrictions?.toBuilder();
      _complimentCoupon = $v.complimentCoupon?.toBuilder();
      _coupon = $v.coupon?.toBuilder();
      _couponErrorMessage = $v.couponErrorMessage;
      _createdAt = $v.createdAt;
      _currency = $v.currency?.toBuilder();
      _customer = $v.customer;
      _discountRules = $v.discountRules?.toBuilder();
      _freeShippingRule = $v.freeShippingRule.toBuilder();
      _giftCardDetails = $v.giftCardDetails;
      _hasBundleOffer = $v.hasBundleOffer;
      _id = $v.id;
      _isReserved = $v.isReserved;
      _loyaltyAppliedRedemptionMethod = $v.loyaltyAppliedRedemptionMethod
          ?.toBuilder();
      _paymentMethod = $v.paymentMethod;
      _phase = $v.phase;
      _products = $v.products?.toBuilder();
      _productsCount = $v.productsCount;
      _productsSubtotal = $v.productsSubtotal;
      _productsWeight = $v.productsWeight;
      _progressMeters = $v.progressMeters?.toBuilder();
      _requiredCustomerEmail = $v.requiredCustomerEmail;
      _requiresShipping = $v.requiresShipping;
      _serviceFeeConfig = $v.serviceFeeConfig?.toBuilder();
      _sessionId = $v.sessionId;
      _shippingAddress = $v.shippingAddress;
      _shippingMethod = $v.shippingMethod;
      _skipAddress = $v.skipAddress;
      _total = $v.total?.toBuilder();
      _totalValue = $v.totalValue;
      _totals = $v.totals?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Cart other) {
    _$v = other as _$Cart;
  }

  @override
  void update(void Function(CartBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Cart build() => _build();

  _$Cart _build() {
    _$Cart _$result;
    try {
      _$result =
          _$v ??
          _$Cart._(
            basketUrl: basketUrl,
            bundleOffers: _bundleOffers?.build(),
            checkoutRestrictions: _checkoutRestrictions?.build(),
            complimentCoupon: _complimentCoupon?.build(),
            coupon: _coupon?.build(),
            couponErrorMessage: couponErrorMessage,
            createdAt: createdAt,
            currency: _currency?.build(),
            customer: customer,
            discountRules: _discountRules?.build(),
            freeShippingRule: freeShippingRule.build(),
            giftCardDetails: giftCardDetails,
            hasBundleOffer: BuiltValueNullFieldError.checkNotNull(
              hasBundleOffer,
              r'Cart',
              'hasBundleOffer',
            ),
            id: id,
            isReserved: isReserved,
            loyaltyAppliedRedemptionMethod: _loyaltyAppliedRedemptionMethod
                ?.build(),
            paymentMethod: paymentMethod,
            phase: phase,
            products: _products?.build(),
            productsCount: productsCount,
            productsSubtotal: productsSubtotal,
            productsWeight: productsWeight,
            progressMeters: _progressMeters?.build(),
            requiredCustomerEmail: requiredCustomerEmail,
            requiresShipping: requiresShipping,
            serviceFeeConfig: _serviceFeeConfig?.build(),
            sessionId: sessionId,
            shippingAddress: shippingAddress,
            shippingMethod: shippingMethod,
            skipAddress: skipAddress,
            total: _total?.build(),
            totalValue: BuiltValueNullFieldError.checkNotNull(
              totalValue,
              r'Cart',
              'totalValue',
            ),
            totals: _totals?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'bundleOffers';
        _bundleOffers?.build();
        _$failedField = 'checkoutRestrictions';
        _checkoutRestrictions?.build();
        _$failedField = 'complimentCoupon';
        _complimentCoupon?.build();
        _$failedField = 'coupon';
        _coupon?.build();

        _$failedField = 'currency';
        _currency?.build();

        _$failedField = 'discountRules';
        _discountRules?.build();
        _$failedField = 'freeShippingRule';
        freeShippingRule.build();

        _$failedField = 'loyaltyAppliedRedemptionMethod';
        _loyaltyAppliedRedemptionMethod?.build();

        _$failedField = 'products';
        _products?.build();

        _$failedField = 'progressMeters';
        _progressMeters?.build();

        _$failedField = 'serviceFeeConfig';
        _serviceFeeConfig?.build();

        _$failedField = 'total';
        _total?.build();

        _$failedField = 'totals';
        _totals?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(r'Cart', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
