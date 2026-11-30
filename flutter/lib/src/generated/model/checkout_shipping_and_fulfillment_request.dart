//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/cart_consignee_shipping_address.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'checkout_shipping_and_fulfillment_request.g.dart';

/// CheckoutShippingAndFulfillmentRequest
///
/// Properties:
/// * [address] 
/// * [addressId] 
/// * [fulfillmentType] - the order fulfillment type, delivery requires a shipping address while pickup requires a pickup shipping method
/// * [inventoryId] - the inventory to use for allocating cart items quantities
/// * [shippingMethodId] 
@BuiltValue()
abstract class CheckoutShippingAndFulfillmentRequest implements Built<CheckoutShippingAndFulfillmentRequest, CheckoutShippingAndFulfillmentRequestBuilder> {
  @BuiltValueField(wireName: r'address')
  CartConsigneeShippingAddress? get address;

  @BuiltValueField(wireName: r'address_id')
  int? get addressId;

  /// the order fulfillment type, delivery requires a shipping address while pickup requires a pickup shipping method
  @BuiltValueField(wireName: r'fulfillment_type')
  CheckoutShippingAndFulfillmentRequestFulfillmentTypeEnum get fulfillmentType;
  // enum fulfillmentTypeEnum {  delivery,  pickup,  };

  /// the inventory to use for allocating cart items quantities
  @BuiltValueField(wireName: r'inventory_id')
  String get inventoryId;

  @BuiltValueField(wireName: r'shipping_method_id')
  int? get shippingMethodId;

  CheckoutShippingAndFulfillmentRequest._();

  factory CheckoutShippingAndFulfillmentRequest([void updates(CheckoutShippingAndFulfillmentRequestBuilder b)]) = _$CheckoutShippingAndFulfillmentRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CheckoutShippingAndFulfillmentRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CheckoutShippingAndFulfillmentRequest> get serializer => _$CheckoutShippingAndFulfillmentRequestSerializer();
}

class _$CheckoutShippingAndFulfillmentRequestSerializer implements PrimitiveSerializer<CheckoutShippingAndFulfillmentRequest> {
  @override
  final Iterable<Type> types = const [CheckoutShippingAndFulfillmentRequest, _$CheckoutShippingAndFulfillmentRequest];

  @override
  final String wireName = r'CheckoutShippingAndFulfillmentRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CheckoutShippingAndFulfillmentRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.address != null) {
      yield r'address';
      yield serializers.serialize(
        object.address,
        specifiedType: const FullType(CartConsigneeShippingAddress),
      );
    }
    if (object.addressId != null) {
      yield r'address_id';
      yield serializers.serialize(
        object.addressId,
        specifiedType: const FullType.nullable(int),
      );
    }
    yield r'fulfillment_type';
    yield serializers.serialize(
      object.fulfillmentType,
      specifiedType: const FullType(CheckoutShippingAndFulfillmentRequestFulfillmentTypeEnum),
    );
    yield r'inventory_id';
    yield serializers.serialize(
      object.inventoryId,
      specifiedType: const FullType(String),
    );
    if (object.shippingMethodId != null) {
      yield r'shipping_method_id';
      yield serializers.serialize(
        object.shippingMethodId,
        specifiedType: const FullType.nullable(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    CheckoutShippingAndFulfillmentRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CheckoutShippingAndFulfillmentRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'address':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(CartConsigneeShippingAddress),
          ) as CartConsigneeShippingAddress;
          result.address.replace(valueDes);
          break;
        case r'address_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.addressId = valueDes;
          break;
        case r'fulfillment_type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(CheckoutShippingAndFulfillmentRequestFulfillmentTypeEnum),
          ) as CheckoutShippingAndFulfillmentRequestFulfillmentTypeEnum;
          result.fulfillmentType = valueDes;
          break;
        case r'inventory_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.inventoryId = valueDes;
          break;
        case r'shipping_method_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.shippingMethodId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CheckoutShippingAndFulfillmentRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CheckoutShippingAndFulfillmentRequestBuilder();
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

class CheckoutShippingAndFulfillmentRequestFulfillmentTypeEnum extends EnumClass {

  /// the order fulfillment type, delivery requires a shipping address while pickup requires a pickup shipping method
  @BuiltValueEnumConst(wireName: r'delivery')
  static const CheckoutShippingAndFulfillmentRequestFulfillmentTypeEnum delivery = _$checkoutShippingAndFulfillmentRequestFulfillmentTypeEnum_delivery;
  /// the order fulfillment type, delivery requires a shipping address while pickup requires a pickup shipping method
  @BuiltValueEnumConst(wireName: r'pickup')
  static const CheckoutShippingAndFulfillmentRequestFulfillmentTypeEnum pickup = _$checkoutShippingAndFulfillmentRequestFulfillmentTypeEnum_pickup;

  static Serializer<CheckoutShippingAndFulfillmentRequestFulfillmentTypeEnum> get serializer => _$checkoutShippingAndFulfillmentRequestFulfillmentTypeEnumSerializer;

  const CheckoutShippingAndFulfillmentRequestFulfillmentTypeEnum._(String name): super(name);

  static BuiltSet<CheckoutShippingAndFulfillmentRequestFulfillmentTypeEnum> get values => _$checkoutShippingAndFulfillmentRequestFulfillmentTypeEnumValues;
  static CheckoutShippingAndFulfillmentRequestFulfillmentTypeEnum valueOf(String name) => _$checkoutShippingAndFulfillmentRequestFulfillmentTypeEnumValueOf(name);
}

