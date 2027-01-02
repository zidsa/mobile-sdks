//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/customer_note.dart';
import 'package:built_collection/built_collection.dart';
import 'package:zid_mobile_sdks/src/generated/model/logo.dart';
import 'package:zid_mobile_sdks/src/generated/model/loyalty_cashback_rule.dart';
import 'package:zid_mobile_sdks/src/generated/model/checkout_restrictions.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'checkout_settings.g.dart';

/// CheckoutSettings
///
/// Properties:
/// * [checkoutRestrictions] 
/// * [customerNote] 
/// * [giftOrderSettings] 
/// * [isApplePayCartCurrencyEnabled] 
/// * [isApplePayDefaultPaymentMethod] 
/// * [isApplePayEnabled] 
/// * [isApplePayEnabledInAllBrowsers] 
/// * [isApplePayQuickCheckoutEnabled] 
/// * [isBuyAsAGuestEnabled] 
/// * [isBuyAsB2bEnabled] 
/// * [isCheckoutPopupV2Enabled] 
/// * [isCheckoutV2Enabled] 
/// * [isCouponFormEnabled] 
/// * [isCustomerNoteExpanded] 
/// * [isCustomerReferralEnabled] 
/// * [isCustomerWalletsEnabled] 
/// * [isDifferentConsigneeAllowed] 
/// * [isDirectGuestCheckoutEnabled] 
/// * [isGiftOrderEnabled] 
/// * [isGiftingV2Enabled] 
/// * [isGmapsAndSplInAddressEnabled] 
/// * [isGmapsInAddressEnabled] 
/// * [isGmapsInAddressMandatory] 
/// * [isInternationalChargeNoticeEnabled] 
/// * [isLoyaltyEnabled] 
/// * [isMadfuCartWidgetEnabled] 
/// * [isMadfuProductWidgetEnabled] 
/// * [isMispayCartWidgetEnabled] 
/// * [isMokafaaEnabled] 
/// * [isMoneyhashQitafEnabled] 
/// * [isMultiDiscountsSupported] 
/// * [isOrderCompletedV2Enabled] 
/// * [isQitafEnabled] 
/// * [isSellingBlocked] 
/// * [isShippingAddressesExpandedView] 
/// * [isSinglePageCheckoutEnabled] 
/// * [isSplInAddressEnabled] 
/// * [isTabbyCartWidgetEnabled] 
/// * [isTabbyCheckoutWidgetEnabled] 
/// * [isTamaraCartWidgetEnabled] 
/// * [loyaltyCashbackRules] 
/// * [mispayWidgetAccessKey] 
/// * [paymentMethods] 
/// * [reorderEnabled] 
/// * [shippingMethods] 
/// * [showCheckoutAsPopup] 
/// * [showPickupOptionStockAvailabilityForCheckout] 
/// * [tamaraPublicKey] 
/// * [tamaraSupportedCurrencies] 
/// * [zidpayCountryCode] 
/// * [zidpayMerchantId] 
@BuiltValue()
abstract class CheckoutSettings implements Built<CheckoutSettings, CheckoutSettingsBuilder> {
  @BuiltValueField(wireName: r'checkout_restrictions')
  CheckoutRestrictions? get checkoutRestrictions;

  @BuiltValueField(wireName: r'customer_note')
  CustomerNote? get customerNote;

  @BuiltValueField(wireName: r'gift_order_settings')
  BuiltMap<String, JsonObject?>? get giftOrderSettings;

  @BuiltValueField(wireName: r'is_apple_pay_cart_currency_enabled')
  bool? get isApplePayCartCurrencyEnabled;

  @BuiltValueField(wireName: r'is_apple_pay_default_payment_method')
  bool? get isApplePayDefaultPaymentMethod;

  @BuiltValueField(wireName: r'is_apple_pay_enabled')
  bool? get isApplePayEnabled;

  @BuiltValueField(wireName: r'is_apple_pay_enabled_in_all_browsers')
  bool? get isApplePayEnabledInAllBrowsers;

  @BuiltValueField(wireName: r'is_apple_pay_quick_checkout_enabled')
  bool? get isApplePayQuickCheckoutEnabled;

  @BuiltValueField(wireName: r'is_buy_as_a_guest_enabled')
  bool? get isBuyAsAGuestEnabled;

  @BuiltValueField(wireName: r'is_buy_as_b2b_enabled')
  bool? get isBuyAsB2bEnabled;

  @BuiltValueField(wireName: r'is_checkout_popup_v2_enabled')
  bool? get isCheckoutPopupV2Enabled;

  @BuiltValueField(wireName: r'is_checkout_v2_enabled')
  bool? get isCheckoutV2Enabled;

  @BuiltValueField(wireName: r'is_coupon_form_enabled')
  bool? get isCouponFormEnabled;

  @BuiltValueField(wireName: r'is_customer_note_expanded')
  bool? get isCustomerNoteExpanded;

  @BuiltValueField(wireName: r'is_customer_referral_enabled')
  bool? get isCustomerReferralEnabled;

  @BuiltValueField(wireName: r'is_customer_wallets_enabled')
  bool? get isCustomerWalletsEnabled;

  @BuiltValueField(wireName: r'is_different_consignee_allowed')
  bool? get isDifferentConsigneeAllowed;

  @BuiltValueField(wireName: r'is_direct_guest_checkout_enabled')
  bool? get isDirectGuestCheckoutEnabled;

  @BuiltValueField(wireName: r'is_gift_order_enabled')
  bool? get isGiftOrderEnabled;

  @BuiltValueField(wireName: r'is_gifting_v2_enabled')
  bool? get isGiftingV2Enabled;

  @BuiltValueField(wireName: r'is_gmaps_and_spl_in_address_enabled')
  bool? get isGmapsAndSplInAddressEnabled;

  @BuiltValueField(wireName: r'is_gmaps_in_address_enabled')
  bool? get isGmapsInAddressEnabled;

  @BuiltValueField(wireName: r'is_gmaps_in_address_mandatory')
  bool? get isGmapsInAddressMandatory;

  @BuiltValueField(wireName: r'is_international_charge_notice_enabled')
  bool? get isInternationalChargeNoticeEnabled;

  @BuiltValueField(wireName: r'is_loyalty_enabled')
  bool? get isLoyaltyEnabled;

  @BuiltValueField(wireName: r'is_madfu_cart_widget_enabled')
  bool? get isMadfuCartWidgetEnabled;

  @BuiltValueField(wireName: r'is_madfu_product_widget_enabled')
  bool? get isMadfuProductWidgetEnabled;

  @BuiltValueField(wireName: r'is_mispay_cart_widget_enabled')
  bool? get isMispayCartWidgetEnabled;

  @BuiltValueField(wireName: r'is_mokafaa_enabled')
  bool? get isMokafaaEnabled;

  @BuiltValueField(wireName: r'is_moneyhash_qitaf_enabled')
  bool? get isMoneyhashQitafEnabled;

  @BuiltValueField(wireName: r'is_multi_discounts_supported')
  bool? get isMultiDiscountsSupported;

  @BuiltValueField(wireName: r'is_order_completed_v2_enabled')
  bool? get isOrderCompletedV2Enabled;

  @BuiltValueField(wireName: r'is_qitaf_enabled')
  bool? get isQitafEnabled;

  @BuiltValueField(wireName: r'is_selling_blocked')
  bool? get isSellingBlocked;

  @BuiltValueField(wireName: r'is_shipping_addresses_expanded_view')
  bool? get isShippingAddressesExpandedView;

  @BuiltValueField(wireName: r'is_single_page_checkout_enabled')
  bool? get isSinglePageCheckoutEnabled;

  @BuiltValueField(wireName: r'is_spl_in_address_enabled')
  bool? get isSplInAddressEnabled;

  @BuiltValueField(wireName: r'is_tabby_cart_widget_enabled')
  bool? get isTabbyCartWidgetEnabled;

  @BuiltValueField(wireName: r'is_tabby_checkout_widget_enabled')
  bool? get isTabbyCheckoutWidgetEnabled;

  @BuiltValueField(wireName: r'is_tamara_cart_widget_enabled')
  bool? get isTamaraCartWidgetEnabled;

  @BuiltValueField(wireName: r'loyalty_cashback_rules')
  BuiltList<LoyaltyCashbackRule>? get loyaltyCashbackRules;

  @BuiltValueField(wireName: r'mispay_widget_access_key')
  String? get mispayWidgetAccessKey;

  @BuiltValueField(wireName: r'payment_methods')
  BuiltList<Logo>? get paymentMethods;

  @BuiltValueField(wireName: r'reorder_enabled')
  bool? get reorderEnabled;

  @BuiltValueField(wireName: r'shipping_methods')
  BuiltList<Logo>? get shippingMethods;

  @BuiltValueField(wireName: r'show_checkout_as_popup')
  bool? get showCheckoutAsPopup;

  @BuiltValueField(wireName: r'show_pickup_option_stock_availability_for_checkout')
  bool? get showPickupOptionStockAvailabilityForCheckout;

  @BuiltValueField(wireName: r'tamara_public_key')
  String? get tamaraPublicKey;

  @BuiltValueField(wireName: r'tamara_supported_currencies')
  BuiltList<String>? get tamaraSupportedCurrencies;

  @BuiltValueField(wireName: r'zidpay_country_code')
  String? get zidpayCountryCode;

  @BuiltValueField(wireName: r'zidpay_merchant_id')
  String? get zidpayMerchantId;

  CheckoutSettings._();

  factory CheckoutSettings([void updates(CheckoutSettingsBuilder b)]) = _$CheckoutSettings;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CheckoutSettingsBuilder b) => b
      ..isGiftingV2Enabled = false;

  @BuiltValueSerializer(custom: true)
  static Serializer<CheckoutSettings> get serializer => _$CheckoutSettingsSerializer();
}

class _$CheckoutSettingsSerializer implements PrimitiveSerializer<CheckoutSettings> {
  @override
  final Iterable<Type> types = const [CheckoutSettings, _$CheckoutSettings];

  @override
  final String wireName = r'CheckoutSettings';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CheckoutSettings object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.checkoutRestrictions != null) {
      yield r'checkout_restrictions';
      yield serializers.serialize(
        object.checkoutRestrictions,
        specifiedType: const FullType(CheckoutRestrictions),
      );
    }
    if (object.customerNote != null) {
      yield r'customer_note';
      yield serializers.serialize(
        object.customerNote,
        specifiedType: const FullType(CustomerNote),
      );
    }
    if (object.giftOrderSettings != null) {
      yield r'gift_order_settings';
      yield serializers.serialize(
        object.giftOrderSettings,
        specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
      );
    }
    if (object.isApplePayCartCurrencyEnabled != null) {
      yield r'is_apple_pay_cart_currency_enabled';
      yield serializers.serialize(
        object.isApplePayCartCurrencyEnabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.isApplePayDefaultPaymentMethod != null) {
      yield r'is_apple_pay_default_payment_method';
      yield serializers.serialize(
        object.isApplePayDefaultPaymentMethod,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.isApplePayEnabled != null) {
      yield r'is_apple_pay_enabled';
      yield serializers.serialize(
        object.isApplePayEnabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.isApplePayEnabledInAllBrowsers != null) {
      yield r'is_apple_pay_enabled_in_all_browsers';
      yield serializers.serialize(
        object.isApplePayEnabledInAllBrowsers,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.isApplePayQuickCheckoutEnabled != null) {
      yield r'is_apple_pay_quick_checkout_enabled';
      yield serializers.serialize(
        object.isApplePayQuickCheckoutEnabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.isBuyAsAGuestEnabled != null) {
      yield r'is_buy_as_a_guest_enabled';
      yield serializers.serialize(
        object.isBuyAsAGuestEnabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.isBuyAsB2bEnabled != null) {
      yield r'is_buy_as_b2b_enabled';
      yield serializers.serialize(
        object.isBuyAsB2bEnabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.isCheckoutPopupV2Enabled != null) {
      yield r'is_checkout_popup_v2_enabled';
      yield serializers.serialize(
        object.isCheckoutPopupV2Enabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.isCheckoutV2Enabled != null) {
      yield r'is_checkout_v2_enabled';
      yield serializers.serialize(
        object.isCheckoutV2Enabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.isCouponFormEnabled != null) {
      yield r'is_coupon_form_enabled';
      yield serializers.serialize(
        object.isCouponFormEnabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.isCustomerNoteExpanded != null) {
      yield r'is_customer_note_expanded';
      yield serializers.serialize(
        object.isCustomerNoteExpanded,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.isCustomerReferralEnabled != null) {
      yield r'is_customer_referral_enabled';
      yield serializers.serialize(
        object.isCustomerReferralEnabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.isCustomerWalletsEnabled != null) {
      yield r'is_customer_wallets_enabled';
      yield serializers.serialize(
        object.isCustomerWalletsEnabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.isDifferentConsigneeAllowed != null) {
      yield r'is_different_consignee_allowed';
      yield serializers.serialize(
        object.isDifferentConsigneeAllowed,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.isDirectGuestCheckoutEnabled != null) {
      yield r'is_direct_guest_checkout_enabled';
      yield serializers.serialize(
        object.isDirectGuestCheckoutEnabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.isGiftOrderEnabled != null) {
      yield r'is_gift_order_enabled';
      yield serializers.serialize(
        object.isGiftOrderEnabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.isGiftingV2Enabled != null) {
      yield r'is_gifting_v2_enabled';
      yield serializers.serialize(
        object.isGiftingV2Enabled,
        specifiedType: const FullType(bool),
      );
    }
    if (object.isGmapsAndSplInAddressEnabled != null) {
      yield r'is_gmaps_and_spl_in_address_enabled';
      yield serializers.serialize(
        object.isGmapsAndSplInAddressEnabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.isGmapsInAddressEnabled != null) {
      yield r'is_gmaps_in_address_enabled';
      yield serializers.serialize(
        object.isGmapsInAddressEnabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.isGmapsInAddressMandatory != null) {
      yield r'is_gmaps_in_address_mandatory';
      yield serializers.serialize(
        object.isGmapsInAddressMandatory,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.isInternationalChargeNoticeEnabled != null) {
      yield r'is_international_charge_notice_enabled';
      yield serializers.serialize(
        object.isInternationalChargeNoticeEnabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.isLoyaltyEnabled != null) {
      yield r'is_loyalty_enabled';
      yield serializers.serialize(
        object.isLoyaltyEnabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.isMadfuCartWidgetEnabled != null) {
      yield r'is_madfu_cart_widget_enabled';
      yield serializers.serialize(
        object.isMadfuCartWidgetEnabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.isMadfuProductWidgetEnabled != null) {
      yield r'is_madfu_product_widget_enabled';
      yield serializers.serialize(
        object.isMadfuProductWidgetEnabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.isMispayCartWidgetEnabled != null) {
      yield r'is_mispay_cart_widget_enabled';
      yield serializers.serialize(
        object.isMispayCartWidgetEnabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.isMokafaaEnabled != null) {
      yield r'is_mokafaa_enabled';
      yield serializers.serialize(
        object.isMokafaaEnabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.isMoneyhashQitafEnabled != null) {
      yield r'is_moneyhash_qitaf_enabled';
      yield serializers.serialize(
        object.isMoneyhashQitafEnabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.isMultiDiscountsSupported != null) {
      yield r'is_multi_discounts_supported';
      yield serializers.serialize(
        object.isMultiDiscountsSupported,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.isOrderCompletedV2Enabled != null) {
      yield r'is_order_completed_v2_enabled';
      yield serializers.serialize(
        object.isOrderCompletedV2Enabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.isQitafEnabled != null) {
      yield r'is_qitaf_enabled';
      yield serializers.serialize(
        object.isQitafEnabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.isSellingBlocked != null) {
      yield r'is_selling_blocked';
      yield serializers.serialize(
        object.isSellingBlocked,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.isShippingAddressesExpandedView != null) {
      yield r'is_shipping_addresses_expanded_view';
      yield serializers.serialize(
        object.isShippingAddressesExpandedView,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.isSinglePageCheckoutEnabled != null) {
      yield r'is_single_page_checkout_enabled';
      yield serializers.serialize(
        object.isSinglePageCheckoutEnabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.isSplInAddressEnabled != null) {
      yield r'is_spl_in_address_enabled';
      yield serializers.serialize(
        object.isSplInAddressEnabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.isTabbyCartWidgetEnabled != null) {
      yield r'is_tabby_cart_widget_enabled';
      yield serializers.serialize(
        object.isTabbyCartWidgetEnabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.isTabbyCheckoutWidgetEnabled != null) {
      yield r'is_tabby_checkout_widget_enabled';
      yield serializers.serialize(
        object.isTabbyCheckoutWidgetEnabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.isTamaraCartWidgetEnabled != null) {
      yield r'is_tamara_cart_widget_enabled';
      yield serializers.serialize(
        object.isTamaraCartWidgetEnabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.loyaltyCashbackRules != null) {
      yield r'loyalty_cashback_rules';
      yield serializers.serialize(
        object.loyaltyCashbackRules,
        specifiedType: const FullType.nullable(BuiltList, [FullType(LoyaltyCashbackRule)]),
      );
    }
    if (object.mispayWidgetAccessKey != null) {
      yield r'mispay_widget_access_key';
      yield serializers.serialize(
        object.mispayWidgetAccessKey,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.paymentMethods != null) {
      yield r'payment_methods';
      yield serializers.serialize(
        object.paymentMethods,
        specifiedType: const FullType.nullable(BuiltList, [FullType(Logo)]),
      );
    }
    if (object.reorderEnabled != null) {
      yield r'reorder_enabled';
      yield serializers.serialize(
        object.reorderEnabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.shippingMethods != null) {
      yield r'shipping_methods';
      yield serializers.serialize(
        object.shippingMethods,
        specifiedType: const FullType.nullable(BuiltList, [FullType(Logo)]),
      );
    }
    if (object.showCheckoutAsPopup != null) {
      yield r'show_checkout_as_popup';
      yield serializers.serialize(
        object.showCheckoutAsPopup,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.showPickupOptionStockAvailabilityForCheckout != null) {
      yield r'show_pickup_option_stock_availability_for_checkout';
      yield serializers.serialize(
        object.showPickupOptionStockAvailabilityForCheckout,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.tamaraPublicKey != null) {
      yield r'tamara_public_key';
      yield serializers.serialize(
        object.tamaraPublicKey,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.tamaraSupportedCurrencies != null) {
      yield r'tamara_supported_currencies';
      yield serializers.serialize(
        object.tamaraSupportedCurrencies,
        specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
      );
    }
    if (object.zidpayCountryCode != null) {
      yield r'zidpay_country_code';
      yield serializers.serialize(
        object.zidpayCountryCode,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.zidpayMerchantId != null) {
      yield r'zidpay_merchant_id';
      yield serializers.serialize(
        object.zidpayMerchantId,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    CheckoutSettings object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CheckoutSettingsBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'checkout_restrictions':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(CheckoutRestrictions),
          ) as CheckoutRestrictions;
          result.checkoutRestrictions.replace(valueDes);
          break;
        case r'customer_note':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(CustomerNote),
          ) as CustomerNote;
          result.customerNote.replace(valueDes);
          break;
        case r'gift_order_settings':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>?;
          if (valueDes == null) continue;
          result.giftOrderSettings.replace(valueDes);
          break;
        case r'is_apple_pay_cart_currency_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isApplePayCartCurrencyEnabled = valueDes;
          break;
        case r'is_apple_pay_default_payment_method':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isApplePayDefaultPaymentMethod = valueDes;
          break;
        case r'is_apple_pay_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isApplePayEnabled = valueDes;
          break;
        case r'is_apple_pay_enabled_in_all_browsers':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isApplePayEnabledInAllBrowsers = valueDes;
          break;
        case r'is_apple_pay_quick_checkout_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isApplePayQuickCheckoutEnabled = valueDes;
          break;
        case r'is_buy_as_a_guest_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isBuyAsAGuestEnabled = valueDes;
          break;
        case r'is_buy_as_b2b_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isBuyAsB2bEnabled = valueDes;
          break;
        case r'is_checkout_popup_v2_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isCheckoutPopupV2Enabled = valueDes;
          break;
        case r'is_checkout_v2_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isCheckoutV2Enabled = valueDes;
          break;
        case r'is_coupon_form_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isCouponFormEnabled = valueDes;
          break;
        case r'is_customer_note_expanded':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isCustomerNoteExpanded = valueDes;
          break;
        case r'is_customer_referral_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isCustomerReferralEnabled = valueDes;
          break;
        case r'is_customer_wallets_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isCustomerWalletsEnabled = valueDes;
          break;
        case r'is_different_consignee_allowed':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isDifferentConsigneeAllowed = valueDes;
          break;
        case r'is_direct_guest_checkout_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isDirectGuestCheckoutEnabled = valueDes;
          break;
        case r'is_gift_order_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isGiftOrderEnabled = valueDes;
          break;
        case r'is_gifting_v2_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isGiftingV2Enabled = valueDes;
          break;
        case r'is_gmaps_and_spl_in_address_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isGmapsAndSplInAddressEnabled = valueDes;
          break;
        case r'is_gmaps_in_address_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isGmapsInAddressEnabled = valueDes;
          break;
        case r'is_gmaps_in_address_mandatory':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isGmapsInAddressMandatory = valueDes;
          break;
        case r'is_international_charge_notice_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isInternationalChargeNoticeEnabled = valueDes;
          break;
        case r'is_loyalty_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isLoyaltyEnabled = valueDes;
          break;
        case r'is_madfu_cart_widget_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isMadfuCartWidgetEnabled = valueDes;
          break;
        case r'is_madfu_product_widget_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isMadfuProductWidgetEnabled = valueDes;
          break;
        case r'is_mispay_cart_widget_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isMispayCartWidgetEnabled = valueDes;
          break;
        case r'is_mokafaa_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isMokafaaEnabled = valueDes;
          break;
        case r'is_moneyhash_qitaf_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isMoneyhashQitafEnabled = valueDes;
          break;
        case r'is_multi_discounts_supported':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isMultiDiscountsSupported = valueDes;
          break;
        case r'is_order_completed_v2_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isOrderCompletedV2Enabled = valueDes;
          break;
        case r'is_qitaf_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isQitafEnabled = valueDes;
          break;
        case r'is_selling_blocked':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isSellingBlocked = valueDes;
          break;
        case r'is_shipping_addresses_expanded_view':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isShippingAddressesExpandedView = valueDes;
          break;
        case r'is_single_page_checkout_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isSinglePageCheckoutEnabled = valueDes;
          break;
        case r'is_spl_in_address_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isSplInAddressEnabled = valueDes;
          break;
        case r'is_tabby_cart_widget_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isTabbyCartWidgetEnabled = valueDes;
          break;
        case r'is_tabby_checkout_widget_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isTabbyCheckoutWidgetEnabled = valueDes;
          break;
        case r'is_tamara_cart_widget_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isTamaraCartWidgetEnabled = valueDes;
          break;
        case r'loyalty_cashback_rules':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(LoyaltyCashbackRule)]),
          ) as BuiltList<LoyaltyCashbackRule>?;
          if (valueDes == null) continue;
          result.loyaltyCashbackRules.replace(valueDes);
          break;
        case r'mispay_widget_access_key':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.mispayWidgetAccessKey = valueDes;
          break;
        case r'payment_methods':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(Logo)]),
          ) as BuiltList<Logo>?;
          if (valueDes == null) continue;
          result.paymentMethods.replace(valueDes);
          break;
        case r'reorder_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.reorderEnabled = valueDes;
          break;
        case r'shipping_methods':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(Logo)]),
          ) as BuiltList<Logo>?;
          if (valueDes == null) continue;
          result.shippingMethods.replace(valueDes);
          break;
        case r'show_checkout_as_popup':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.showCheckoutAsPopup = valueDes;
          break;
        case r'show_pickup_option_stock_availability_for_checkout':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.showPickupOptionStockAvailabilityForCheckout = valueDes;
          break;
        case r'tamara_public_key':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.tamaraPublicKey = valueDes;
          break;
        case r'tamara_supported_currencies':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.tamaraSupportedCurrencies.replace(valueDes);
          break;
        case r'zidpay_country_code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.zidpayCountryCode = valueDes;
          break;
        case r'zidpay_merchant_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.zidpayMerchantId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CheckoutSettings deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CheckoutSettingsBuilder();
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

