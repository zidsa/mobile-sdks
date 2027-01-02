//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/cart_totals.dart';
import 'package:built_collection/built_collection.dart';
import 'package:zid_mobile_sdks/src/generated/model/cart_coupon.dart';
import 'package:zid_mobile_sdks/src/generated/model/cart_product.dart';
import 'package:zid_mobile_sdks/src/generated/model/free_shipping_discount_rule.dart';
import 'package:zid_mobile_sdks/src/generated/model/cart_currency.dart';
import 'package:zid_mobile_sdks/src/generated/model/cart_bundle_offer.dart';
import 'package:zid_mobile_sdks/src/generated/model/discount_rule.dart';
import 'package:zid_mobile_sdks/src/generated/model/checkout_restrictions.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'cart.g.dart';

/// Cart
///
/// Properties:
/// * [basketUrl] 
/// * [bundleOffers] 
/// * [checkoutRestrictions] 
/// * [complimentCoupon] 
/// * [coupon] 
/// * [couponErrorMessage] 
/// * [createdAt] 
/// * [currency] 
/// * [customer] 
/// * [discountRules] 
/// * [freeShippingRule] 
/// * [giftCardDetails] 
/// * [hasBundleOffer] 
/// * [id] 
/// * [isReserved] 
/// * [loyaltyAppliedRedemptionMethod] 
/// * [paymentMethod] 
/// * [phase] 
/// * [products] 
/// * [productsCount] 
/// * [productsSubtotal] 
/// * [productsWeight] 
/// * [progressMeters] 
/// * [requiredCustomerEmail] 
/// * [requiresShipping] 
/// * [serviceFeeConfig] 
/// * [sessionId] 
/// * [shippingAddress] 
/// * [shippingMethod] 
/// * [skipAddress] 
/// * [total] 
/// * [totalValue] 
/// * [totals] 
@BuiltValue()
abstract class Cart implements Built<Cart, CartBuilder> {
  @BuiltValueField(wireName: r'basket_url')
  String? get basketUrl;

  @BuiltValueField(wireName: r'bundle_offers')
  BuiltList<CartBundleOffer>? get bundleOffers;

  @BuiltValueField(wireName: r'checkout_restrictions')
  CheckoutRestrictions? get checkoutRestrictions;

  @BuiltValueField(wireName: r'compliment_coupon')
  CartCoupon? get complimentCoupon;

  @BuiltValueField(wireName: r'coupon')
  CartCoupon? get coupon;

  @BuiltValueField(wireName: r'coupon_error_message')
  String? get couponErrorMessage;

  @BuiltValueField(wireName: r'created_at')
  DateTime? get createdAt;

  @BuiltValueField(wireName: r'currency')
  CartCurrency? get currency;

  @BuiltValueField(wireName: r'customer')
  JsonObject? get customer;

  @BuiltValueField(wireName: r'discount_rules')
  BuiltList<DiscountRule>? get discountRules;

  @BuiltValueField(wireName: r'free_shipping_rule')
  FreeShippingDiscountRule get freeShippingRule;

  @BuiltValueField(wireName: r'gift_card_details')
  JsonObject? get giftCardDetails;

  @BuiltValueField(wireName: r'has_bundle_offer')
  bool get hasBundleOffer;

  @BuiltValueField(wireName: r'id')
  String? get id;

  @BuiltValueField(wireName: r'is_reserved')
  bool? get isReserved;

  @BuiltValueField(wireName: r'loyalty_applied_redemption_method')
  BuiltMap<String, JsonObject?>? get loyaltyAppliedRedemptionMethod;

  @BuiltValueField(wireName: r'payment_method')
  JsonObject? get paymentMethod;

  @BuiltValueField(wireName: r'phase')
  String? get phase;

  @BuiltValueField(wireName: r'products')
  BuiltList<CartProduct>? get products;

  @BuiltValueField(wireName: r'products_count')
  int? get productsCount;

  @BuiltValueField(wireName: r'products_subtotal')
  num? get productsSubtotal;

  @BuiltValueField(wireName: r'products_weight')
  num? get productsWeight;

  @BuiltValueField(wireName: r'progress_meters')
  BuiltList<BuiltMap<String, JsonObject?>>? get progressMeters;

  @BuiltValueField(wireName: r'required_customer_email')
  bool? get requiredCustomerEmail;

  @BuiltValueField(wireName: r'requires_shipping')
  bool? get requiresShipping;

  @BuiltValueField(wireName: r'service_fee_config')
  BuiltMap<String, JsonObject?>? get serviceFeeConfig;

  @BuiltValueField(wireName: r'session_id')
  String? get sessionId;

  @BuiltValueField(wireName: r'shipping_address')
  JsonObject? get shippingAddress;

  @BuiltValueField(wireName: r'shipping_method')
  JsonObject? get shippingMethod;

  @BuiltValueField(wireName: r'skip_address')
  bool? get skipAddress;

  @BuiltValueField(wireName: r'total')
  CartTotals? get total;

  @BuiltValueField(wireName: r'total_value')
  num get totalValue;

  @BuiltValueField(wireName: r'totals')
  BuiltList<CartTotals>? get totals;

  Cart._();

  factory Cart([void updates(CartBuilder b)]) = _$Cart;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CartBuilder b) => b
      ..basketUrl = ''
      ..id = ''
      ..isReserved = false
      ..phase = ''
      ..productsCount = 0
      ..productsSubtotal = 0
      ..productsWeight = 0
      ..requiredCustomerEmail = false
      ..requiresShipping = false
      ..sessionId = ''
      ..skipAddress = false;

  @BuiltValueSerializer(custom: true)
  static Serializer<Cart> get serializer => _$CartSerializer();
}

class _$CartSerializer implements PrimitiveSerializer<Cart> {
  @override
  final Iterable<Type> types = const [Cart, _$Cart];

  @override
  final String wireName = r'Cart';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    Cart object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.basketUrl != null) {
      yield r'basket_url';
      yield serializers.serialize(
        object.basketUrl,
        specifiedType: const FullType(String),
      );
    }
    if (object.bundleOffers != null) {
      yield r'bundle_offers';
      yield serializers.serialize(
        object.bundleOffers,
        specifiedType: const FullType(BuiltList, [FullType(CartBundleOffer)]),
      );
    }
    if (object.checkoutRestrictions != null) {
      yield r'checkout_restrictions';
      yield serializers.serialize(
        object.checkoutRestrictions,
        specifiedType: const FullType(CheckoutRestrictions),
      );
    }
    if (object.complimentCoupon != null) {
      yield r'compliment_coupon';
      yield serializers.serialize(
        object.complimentCoupon,
        specifiedType: const FullType(CartCoupon),
      );
    }
    if (object.coupon != null) {
      yield r'coupon';
      yield serializers.serialize(
        object.coupon,
        specifiedType: const FullType(CartCoupon),
      );
    }
    if (object.couponErrorMessage != null) {
      yield r'coupon_error_message';
      yield serializers.serialize(
        object.couponErrorMessage,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.createdAt != null) {
      yield r'created_at';
      yield serializers.serialize(
        object.createdAt,
        specifiedType: const FullType(DateTime),
      );
    }
    if (object.currency != null) {
      yield r'currency';
      yield serializers.serialize(
        object.currency,
        specifiedType: const FullType(CartCurrency),
      );
    }
    if (object.customer != null) {
      yield r'customer';
      yield serializers.serialize(
        object.customer,
        specifiedType: const FullType.nullable(JsonObject),
      );
    }
    if (object.discountRules != null) {
      yield r'discount_rules';
      yield serializers.serialize(
        object.discountRules,
        specifiedType: const FullType(BuiltList, [FullType(DiscountRule)]),
      );
    }
    yield r'free_shipping_rule';
    yield serializers.serialize(
      object.freeShippingRule,
      specifiedType: const FullType(FreeShippingDiscountRule),
    );
    if (object.giftCardDetails != null) {
      yield r'gift_card_details';
      yield serializers.serialize(
        object.giftCardDetails,
        specifiedType: const FullType.nullable(JsonObject),
      );
    }
    yield r'has_bundle_offer';
    yield serializers.serialize(
      object.hasBundleOffer,
      specifiedType: const FullType(bool),
    );
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType(String),
      );
    }
    if (object.isReserved != null) {
      yield r'is_reserved';
      yield serializers.serialize(
        object.isReserved,
        specifiedType: const FullType(bool),
      );
    }
    if (object.loyaltyAppliedRedemptionMethod != null) {
      yield r'loyalty_applied_redemption_method';
      yield serializers.serialize(
        object.loyaltyAppliedRedemptionMethod,
        specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
      );
    }
    if (object.paymentMethod != null) {
      yield r'payment_method';
      yield serializers.serialize(
        object.paymentMethod,
        specifiedType: const FullType.nullable(JsonObject),
      );
    }
    if (object.phase != null) {
      yield r'phase';
      yield serializers.serialize(
        object.phase,
        specifiedType: const FullType(String),
      );
    }
    if (object.products != null) {
      yield r'products';
      yield serializers.serialize(
        object.products,
        specifiedType: const FullType(BuiltList, [FullType(CartProduct)]),
      );
    }
    if (object.productsCount != null) {
      yield r'products_count';
      yield serializers.serialize(
        object.productsCount,
        specifiedType: const FullType(int),
      );
    }
    if (object.productsSubtotal != null) {
      yield r'products_subtotal';
      yield serializers.serialize(
        object.productsSubtotal,
        specifiedType: const FullType(num),
      );
    }
    if (object.productsWeight != null) {
      yield r'products_weight';
      yield serializers.serialize(
        object.productsWeight,
        specifiedType: const FullType(num),
      );
    }
    if (object.progressMeters != null) {
      yield r'progress_meters';
      yield serializers.serialize(
        object.progressMeters,
        specifiedType: const FullType.nullable(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
      );
    }
    if (object.requiredCustomerEmail != null) {
      yield r'required_customer_email';
      yield serializers.serialize(
        object.requiredCustomerEmail,
        specifiedType: const FullType(bool),
      );
    }
    if (object.requiresShipping != null) {
      yield r'requires_shipping';
      yield serializers.serialize(
        object.requiresShipping,
        specifiedType: const FullType(bool),
      );
    }
    if (object.serviceFeeConfig != null) {
      yield r'service_fee_config';
      yield serializers.serialize(
        object.serviceFeeConfig,
        specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
      );
    }
    if (object.sessionId != null) {
      yield r'session_id';
      yield serializers.serialize(
        object.sessionId,
        specifiedType: const FullType(String),
      );
    }
    if (object.shippingAddress != null) {
      yield r'shipping_address';
      yield serializers.serialize(
        object.shippingAddress,
        specifiedType: const FullType.nullable(JsonObject),
      );
    }
    if (object.shippingMethod != null) {
      yield r'shipping_method';
      yield serializers.serialize(
        object.shippingMethod,
        specifiedType: const FullType.nullable(JsonObject),
      );
    }
    if (object.skipAddress != null) {
      yield r'skip_address';
      yield serializers.serialize(
        object.skipAddress,
        specifiedType: const FullType(bool),
      );
    }
    if (object.total != null) {
      yield r'total';
      yield serializers.serialize(
        object.total,
        specifiedType: const FullType(CartTotals),
      );
    }
    yield r'total_value';
    yield serializers.serialize(
      object.totalValue,
      specifiedType: const FullType(num),
    );
    if (object.totals != null) {
      yield r'totals';
      yield serializers.serialize(
        object.totals,
        specifiedType: const FullType.nullable(BuiltList, [FullType(CartTotals)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    Cart object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CartBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'basket_url':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.basketUrl = valueDes;
          break;
        case r'bundle_offers':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(CartBundleOffer)]),
          ) as BuiltList<CartBundleOffer>;
          result.bundleOffers.replace(valueDes);
          break;
        case r'checkout_restrictions':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(CheckoutRestrictions),
          ) as CheckoutRestrictions;
          result.checkoutRestrictions.replace(valueDes);
          break;
        case r'compliment_coupon':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(CartCoupon),
          ) as CartCoupon;
          result.complimentCoupon.replace(valueDes);
          break;
        case r'coupon':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(CartCoupon),
          ) as CartCoupon;
          result.coupon.replace(valueDes);
          break;
        case r'coupon_error_message':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.couponErrorMessage = valueDes;
          break;
        case r'created_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.createdAt = valueDes;
          break;
        case r'currency':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(CartCurrency),
          ) as CartCurrency;
          result.currency.replace(valueDes);
          break;
        case r'customer':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
          result.customer = valueDes;
          break;
        case r'discount_rules':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(DiscountRule)]),
          ) as BuiltList<DiscountRule>;
          result.discountRules.replace(valueDes);
          break;
        case r'free_shipping_rule':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(FreeShippingDiscountRule),
          ) as FreeShippingDiscountRule;
          result.freeShippingRule.replace(valueDes);
          break;
        case r'gift_card_details':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
          result.giftCardDetails = valueDes;
          break;
        case r'has_bundle_offer':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.hasBundleOffer = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'is_reserved':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isReserved = valueDes;
          break;
        case r'loyalty_applied_redemption_method':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>?;
          if (valueDes == null) continue;
          result.loyaltyAppliedRedemptionMethod.replace(valueDes);
          break;
        case r'payment_method':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
          result.paymentMethod = valueDes;
          break;
        case r'phase':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.phase = valueDes;
          break;
        case r'products':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(CartProduct)]),
          ) as BuiltList<CartProduct>;
          result.products.replace(valueDes);
          break;
        case r'products_count':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.productsCount = valueDes;
          break;
        case r'products_subtotal':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.productsSubtotal = valueDes;
          break;
        case r'products_weight':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.productsWeight = valueDes;
          break;
        case r'progress_meters':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
          ) as BuiltList<BuiltMap<String, JsonObject?>>?;
          if (valueDes == null) continue;
          result.progressMeters.replace(valueDes);
          break;
        case r'required_customer_email':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.requiredCustomerEmail = valueDes;
          break;
        case r'requires_shipping':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.requiresShipping = valueDes;
          break;
        case r'service_fee_config':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>?;
          if (valueDes == null) continue;
          result.serviceFeeConfig.replace(valueDes);
          break;
        case r'session_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.sessionId = valueDes;
          break;
        case r'shipping_address':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
          result.shippingAddress = valueDes;
          break;
        case r'shipping_method':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
          result.shippingMethod = valueDes;
          break;
        case r'skip_address':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.skipAddress = valueDes;
          break;
        case r'total':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(CartTotals),
          ) as CartTotals;
          result.total.replace(valueDes);
          break;
        case r'total_value':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.totalValue = valueDes;
          break;
        case r'totals':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(CartTotals)]),
          ) as BuiltList<CartTotals>?;
          if (valueDes == null) continue;
          result.totals.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  Cart deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CartBuilder();
    final serializedList = (serialized as Iterable<Object?>).toList();
    final unhandled = <Object?>[];
    _deserializeProperties(
      serializers,
      serialized,
      specifiedType: specifiedType,
      serializedList: serializedList,
      unhandled: unhandled,
      result: result,
    );
    return result.build();
  }
}

