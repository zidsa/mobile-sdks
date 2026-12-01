//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/order_status.dart';
import 'package:built_collection/built_collection.dart';
import 'package:zid_mobile_sdks/src/generated/model/reverse_order_label_request.dart';
import 'package:zid_mobile_sdks/src/generated/model/order_customer.dart';
import 'package:zid_mobile_sdks/src/generated/model/sadad_bill.dart';
import 'package:zid_mobile_sdks/src/generated/model/order_consignee.dart';
import 'package:zid_mobile_sdks/src/generated/model/order_return_request.dart';
import 'package:zid_mobile_sdks/src/generated/model/payment.dart';
import 'package:zid_mobile_sdks/src/generated/model/shipping.dart';
import 'package:zid_mobile_sdks/src/generated/model/order_product.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'order.g.dart';

/// Order
///
/// Properties:
/// * [canCancelSadadBill] 
/// * [canRequestReturn] 
/// * [codConfirmed] 
/// * [code] 
/// * [consignee] 
/// * [createdAt] 
/// * [currencyCode] 
/// * [customer] 
/// * [hasDifferentConsignee] 
/// * [id] 
/// * [invoiceNumber] 
/// * [isGiftOrder] 
/// * [isGuestCustomer] 
/// * [isOnDemand] 
/// * [isPotentialFraud] 
/// * [isQuickCheckoutOrder] 
/// * [isReferralOrder] 
/// * [isResellerTransaction] 
/// * [issueDate] 
/// * [orderStatus] 
/// * [orderTotal] 
/// * [orderTotalString] 
/// * [orderUrl] 
/// * [payment] 
/// * [paymentStatus] 
/// * [products] 
/// * [requiresNationalAddress] 
/// * [requiresShipping] 
/// * [returnRequest] 
/// * [reverseOrderLabelRequest] 
/// * [reverseOrderLabelRequests] 
/// * [sadadBill] 
/// * [shipping] 
/// * [shippingMethodCode] 
/// * [shouldMerchantSetShippingMethod] 
/// * [source_] 
/// * [sourceCode] 
/// * [storeId] 
/// * [storeName] 
/// * [storeUrl] 
/// * [tags] 
/// * [transactionAmount] 
/// * [transactionAmountString] 
/// * [updatedAt] 
@BuiltValue()
abstract class Order implements Built<Order, OrderBuilder> {
  @BuiltValueField(wireName: r'can_cancel_sadad_bill')
  bool? get canCancelSadadBill;

  @BuiltValueField(wireName: r'can_request_return')
  bool? get canRequestReturn;

  @BuiltValueField(wireName: r'cod_confirmed')
  bool get codConfirmed;

  @BuiltValueField(wireName: r'code')
  String get code;

  @BuiltValueField(wireName: r'consignee')
  OrderConsignee? get consignee;

  @BuiltValueField(wireName: r'created_at')
  DateTime get createdAt;

  @BuiltValueField(wireName: r'currency_code')
  String get currencyCode;

  @BuiltValueField(wireName: r'customer')
  OrderCustomer get customer;

  @BuiltValueField(wireName: r'has_different_consignee')
  bool? get hasDifferentConsignee;

  @BuiltValueField(wireName: r'id')
  int get id;

  @BuiltValueField(wireName: r'invoice_number')
  int get invoiceNumber;

  @BuiltValueField(wireName: r'is_gift_order')
  bool? get isGiftOrder;

  @BuiltValueField(wireName: r'is_guest_customer')
  bool? get isGuestCustomer;

  @BuiltValueField(wireName: r'is_on_demand')
  bool get isOnDemand;

  @BuiltValueField(wireName: r'is_potential_fraud')
  bool get isPotentialFraud;

  @BuiltValueField(wireName: r'is_quick_checkout_order')
  bool? get isQuickCheckoutOrder;

  @BuiltValueField(wireName: r'is_referral_order')
  bool? get isReferralOrder;

  @BuiltValueField(wireName: r'is_reseller_transaction')
  bool get isResellerTransaction;

  @BuiltValueField(wireName: r'issue_date')
  String get issueDate;

  @BuiltValueField(wireName: r'order_status')
  OrderStatus get orderStatus;

  @BuiltValueField(wireName: r'order_total')
  JsonObject? get orderTotal;

  @BuiltValueField(wireName: r'order_total_string')
  String get orderTotalString;

  @BuiltValueField(wireName: r'order_url')
  String get orderUrl;

  @BuiltValueField(wireName: r'payment')
  Payment get payment;

  @BuiltValueField(wireName: r'payment_status')
  String get paymentStatus;

  @BuiltValueField(wireName: r'products')
  BuiltList<OrderProduct>? get products;

  @BuiltValueField(wireName: r'requires_national_address')
  bool? get requiresNationalAddress;

  @BuiltValueField(wireName: r'requires_shipping')
  bool get requiresShipping;

  @BuiltValueField(wireName: r'return_request')
  OrderReturnRequest? get returnRequest;

  @BuiltValueField(wireName: r'reverse_order_label_request')
  ReverseOrderLabelRequest? get reverseOrderLabelRequest;

  @BuiltValueField(wireName: r'reverse_order_label_requests')
  BuiltList<ReverseOrderLabelRequest>? get reverseOrderLabelRequests;

  @BuiltValueField(wireName: r'sadad_bill')
  SadadBill? get sadadBill;

  @BuiltValueField(wireName: r'shipping')
  Shipping get shipping;

  @BuiltValueField(wireName: r'shipping_method_code')
  String? get shippingMethodCode;

  @BuiltValueField(wireName: r'should_merchant_set_shipping_method')
  bool get shouldMerchantSetShippingMethod;

  @BuiltValueField(wireName: r'source')
  String? get source_;

  @BuiltValueField(wireName: r'source_code')
  String? get sourceCode;

  @BuiltValueField(wireName: r'store_id')
  int get storeId;

  @BuiltValueField(wireName: r'store_name')
  String get storeName;

  @BuiltValueField(wireName: r'store_url')
  String get storeUrl;

  @BuiltValueField(wireName: r'tags')
  BuiltList<JsonObject?>? get tags;

  @BuiltValueField(wireName: r'transaction_amount')
  JsonObject? get transactionAmount;

  @BuiltValueField(wireName: r'transaction_amount_string')
  String get transactionAmountString;

  @BuiltValueField(wireName: r'updated_at')
  DateTime get updatedAt;

  Order._();

  factory Order([void updates(OrderBuilder b)]) = _$Order;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(OrderBuilder b) => b
      ..canCancelSadadBill = false
      ..canRequestReturn = false
      ..requiresNationalAddress = false;

  @BuiltValueSerializer(custom: true)
  static Serializer<Order> get serializer => _$OrderSerializer();
}

class _$OrderSerializer implements PrimitiveSerializer<Order> {
  @override
  final Iterable<Type> types = const [Order, _$Order];

  @override
  final String wireName = r'Order';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    Order object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.canCancelSadadBill != null) {
      yield r'can_cancel_sadad_bill';
      yield serializers.serialize(
        object.canCancelSadadBill,
        specifiedType: const FullType(bool),
      );
    }
    if (object.canRequestReturn != null) {
      yield r'can_request_return';
      yield serializers.serialize(
        object.canRequestReturn,
        specifiedType: const FullType(bool),
      );
    }
    yield r'cod_confirmed';
    yield serializers.serialize(
      object.codConfirmed,
      specifiedType: const FullType(bool),
    );
    yield r'code';
    yield serializers.serialize(
      object.code,
      specifiedType: const FullType(String),
    );
    if (object.consignee != null) {
      yield r'consignee';
      yield serializers.serialize(
        object.consignee,
        specifiedType: const FullType(OrderConsignee),
      );
    }
    yield r'created_at';
    yield serializers.serialize(
      object.createdAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'currency_code';
    yield serializers.serialize(
      object.currencyCode,
      specifiedType: const FullType(String),
    );
    yield r'customer';
    yield serializers.serialize(
      object.customer,
      specifiedType: const FullType(OrderCustomer),
    );
    if (object.hasDifferentConsignee != null) {
      yield r'has_different_consignee';
      yield serializers.serialize(
        object.hasDifferentConsignee,
        specifiedType: const FullType.nullable(bool),
      );
    }
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(int),
    );
    yield r'invoice_number';
    yield serializers.serialize(
      object.invoiceNumber,
      specifiedType: const FullType(int),
    );
    if (object.isGiftOrder != null) {
      yield r'is_gift_order';
      yield serializers.serialize(
        object.isGiftOrder,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.isGuestCustomer != null) {
      yield r'is_guest_customer';
      yield serializers.serialize(
        object.isGuestCustomer,
        specifiedType: const FullType.nullable(bool),
      );
    }
    yield r'is_on_demand';
    yield serializers.serialize(
      object.isOnDemand,
      specifiedType: const FullType(bool),
    );
    yield r'is_potential_fraud';
    yield serializers.serialize(
      object.isPotentialFraud,
      specifiedType: const FullType(bool),
    );
    if (object.isQuickCheckoutOrder != null) {
      yield r'is_quick_checkout_order';
      yield serializers.serialize(
        object.isQuickCheckoutOrder,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.isReferralOrder != null) {
      yield r'is_referral_order';
      yield serializers.serialize(
        object.isReferralOrder,
        specifiedType: const FullType.nullable(bool),
      );
    }
    yield r'is_reseller_transaction';
    yield serializers.serialize(
      object.isResellerTransaction,
      specifiedType: const FullType(bool),
    );
    yield r'issue_date';
    yield serializers.serialize(
      object.issueDate,
      specifiedType: const FullType(String),
    );
    yield r'order_status';
    yield serializers.serialize(
      object.orderStatus,
      specifiedType: const FullType(OrderStatus),
    );
    yield r'order_total';
    yield object.orderTotal == null ? null : serializers.serialize(
      object.orderTotal,
      specifiedType: const FullType.nullable(JsonObject),
    );
    yield r'order_total_string';
    yield serializers.serialize(
      object.orderTotalString,
      specifiedType: const FullType(String),
    );
    yield r'order_url';
    yield serializers.serialize(
      object.orderUrl,
      specifiedType: const FullType(String),
    );
    yield r'payment';
    yield serializers.serialize(
      object.payment,
      specifiedType: const FullType(Payment),
    );
    yield r'payment_status';
    yield serializers.serialize(
      object.paymentStatus,
      specifiedType: const FullType(String),
    );
    if (object.products != null) {
      yield r'products';
      yield serializers.serialize(
        object.products,
        specifiedType: const FullType.nullable(BuiltList, [FullType(OrderProduct)]),
      );
    }
    if (object.requiresNationalAddress != null) {
      yield r'requires_national_address';
      yield serializers.serialize(
        object.requiresNationalAddress,
        specifiedType: const FullType(bool),
      );
    }
    yield r'requires_shipping';
    yield serializers.serialize(
      object.requiresShipping,
      specifiedType: const FullType(bool),
    );
    if (object.returnRequest != null) {
      yield r'return_request';
      yield serializers.serialize(
        object.returnRequest,
        specifiedType: const FullType(OrderReturnRequest),
      );
    }
    if (object.reverseOrderLabelRequest != null) {
      yield r'reverse_order_label_request';
      yield serializers.serialize(
        object.reverseOrderLabelRequest,
        specifiedType: const FullType(ReverseOrderLabelRequest),
      );
    }
    if (object.reverseOrderLabelRequests != null) {
      yield r'reverse_order_label_requests';
      yield serializers.serialize(
        object.reverseOrderLabelRequests,
        specifiedType: const FullType(BuiltList, [FullType(ReverseOrderLabelRequest)]),
      );
    }
    if (object.sadadBill != null) {
      yield r'sadad_bill';
      yield serializers.serialize(
        object.sadadBill,
        specifiedType: const FullType(SadadBill),
      );
    }
    yield r'shipping';
    yield serializers.serialize(
      object.shipping,
      specifiedType: const FullType(Shipping),
    );
    if (object.shippingMethodCode != null) {
      yield r'shipping_method_code';
      yield serializers.serialize(
        object.shippingMethodCode,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'should_merchant_set_shipping_method';
    yield serializers.serialize(
      object.shouldMerchantSetShippingMethod,
      specifiedType: const FullType(bool),
    );
    if (object.source_ != null) {
      yield r'source';
      yield serializers.serialize(
        object.source_,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.sourceCode != null) {
      yield r'source_code';
      yield serializers.serialize(
        object.sourceCode,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'store_id';
    yield serializers.serialize(
      object.storeId,
      specifiedType: const FullType(int),
    );
    yield r'store_name';
    yield serializers.serialize(
      object.storeName,
      specifiedType: const FullType(String),
    );
    yield r'store_url';
    yield serializers.serialize(
      object.storeUrl,
      specifiedType: const FullType(String),
    );
    if (object.tags != null) {
      yield r'tags';
      yield serializers.serialize(
        object.tags,
        specifiedType: const FullType(BuiltList, [FullType.nullable(JsonObject)]),
      );
    }
    yield r'transaction_amount';
    yield object.transactionAmount == null ? null : serializers.serialize(
      object.transactionAmount,
      specifiedType: const FullType.nullable(JsonObject),
    );
    yield r'transaction_amount_string';
    yield serializers.serialize(
      object.transactionAmountString,
      specifiedType: const FullType(String),
    );
    yield r'updated_at';
    yield serializers.serialize(
      object.updatedAt,
      specifiedType: const FullType(DateTime),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    Order object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required OrderBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'can_cancel_sadad_bill':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.canCancelSadadBill = valueDes;
          break;
        case r'can_request_return':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.canRequestReturn = valueDes;
          break;
        case r'cod_confirmed':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.codConfirmed = valueDes;
          break;
        case r'code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.code = valueDes;
          break;
        case r'consignee':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(OrderConsignee),
          ) as OrderConsignee;
          result.consignee.replace(valueDes);
          break;
        case r'created_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.createdAt = valueDes;
          break;
        case r'currency_code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.currencyCode = valueDes;
          break;
        case r'customer':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(OrderCustomer),
          ) as OrderCustomer;
          result.customer.replace(valueDes);
          break;
        case r'has_different_consignee':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.hasDifferentConsignee = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.id = valueDes;
          break;
        case r'invoice_number':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.invoiceNumber = valueDes;
          break;
        case r'is_gift_order':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isGiftOrder = valueDes;
          break;
        case r'is_guest_customer':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isGuestCustomer = valueDes;
          break;
        case r'is_on_demand':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isOnDemand = valueDes;
          break;
        case r'is_potential_fraud':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isPotentialFraud = valueDes;
          break;
        case r'is_quick_checkout_order':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isQuickCheckoutOrder = valueDes;
          break;
        case r'is_referral_order':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isReferralOrder = valueDes;
          break;
        case r'is_reseller_transaction':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isResellerTransaction = valueDes;
          break;
        case r'issue_date':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.issueDate = valueDes;
          break;
        case r'order_status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(OrderStatus),
          ) as OrderStatus;
          result.orderStatus.replace(valueDes);
          break;
        case r'order_total':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
          result.orderTotal = valueDes;
          break;
        case r'order_total_string':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.orderTotalString = valueDes;
          break;
        case r'order_url':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.orderUrl = valueDes;
          break;
        case r'payment':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Payment),
          ) as Payment;
          result.payment.replace(valueDes);
          break;
        case r'payment_status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.paymentStatus = valueDes;
          break;
        case r'products':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(OrderProduct)]),
          ) as BuiltList<OrderProduct>?;
          if (valueDes == null) continue;
          result.products.replace(valueDes);
          break;
        case r'requires_national_address':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.requiresNationalAddress = valueDes;
          break;
        case r'requires_shipping':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.requiresShipping = valueDes;
          break;
        case r'return_request':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(OrderReturnRequest),
          ) as OrderReturnRequest;
          result.returnRequest.replace(valueDes);
          break;
        case r'reverse_order_label_request':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ReverseOrderLabelRequest),
          ) as ReverseOrderLabelRequest;
          result.reverseOrderLabelRequest.replace(valueDes);
          break;
        case r'reverse_order_label_requests':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(ReverseOrderLabelRequest)]),
          ) as BuiltList<ReverseOrderLabelRequest>;
          result.reverseOrderLabelRequests.replace(valueDes);
          break;
        case r'sadad_bill':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SadadBill),
          ) as SadadBill;
          result.sadadBill.replace(valueDes);
          break;
        case r'shipping':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Shipping),
          ) as Shipping;
          result.shipping.replace(valueDes);
          break;
        case r'shipping_method_code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.shippingMethodCode = valueDes;
          break;
        case r'should_merchant_set_shipping_method':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.shouldMerchantSetShippingMethod = valueDes;
          break;
        case r'source':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.source_ = valueDes;
          break;
        case r'source_code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.sourceCode = valueDes;
          break;
        case r'store_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.storeId = valueDes;
          break;
        case r'store_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.storeName = valueDes;
          break;
        case r'store_url':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.storeUrl = valueDes;
          break;
        case r'tags':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType.nullable(JsonObject)]),
          ) as BuiltList<JsonObject?>;
          result.tags.replace(valueDes);
          break;
        case r'transaction_amount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
          result.transactionAmount = valueDes;
          break;
        case r'transaction_amount_string':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.transactionAmountString = valueDes;
          break;
        case r'updated_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.updatedAt = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  Order deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = OrderBuilder();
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

