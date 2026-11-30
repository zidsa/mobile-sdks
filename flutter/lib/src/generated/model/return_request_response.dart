//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/return_request_payment.dart';
import 'package:zid_mobile_sdks/src/generated/model/return_request_product.dart';
import 'package:zid_mobile_sdks/src/generated/model/return_shipping_fee.dart';
import 'package:built_collection/built_collection.dart';
import 'package:zid_mobile_sdks/src/generated/model/return_request_status.dart';
import 'package:zid_mobile_sdks/src/generated/model/return_shipment.dart';
import 'package:zid_mobile_sdks/src/generated/model/return_request_address.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'return_request_response.g.dart';

/// One Return Request in full.  ``fee`` is null when the customer pays no Return Shipping Fee; ``payment`` is null until the merchant accepts items on a request with a fee. ``shipment`` is null until the pickup is arranged. ``address_id`` is the saved address the customer picked, which prefills edit; ``address`` is the copy taken on submit or the last edit. Inspection is per product (see ``ReturnRequestProduct``); Backend owns refunds and sends no refund fields.
///
/// Properties:
/// * [address] 
/// * [addressId] 
/// * [createdAt] 
/// * [fee] 
/// * [id] 
/// * [orderId] 
/// * [payment] 
/// * [products] 
/// * [productsCount] 
/// * [shipment] 
/// * [status] 
/// * [total] 
/// * [totalString] 
/// * [updatedAt] 
@BuiltValue()
abstract class ReturnRequestResponse implements Built<ReturnRequestResponse, ReturnRequestResponseBuilder> {
  @BuiltValueField(wireName: r'address')
  ReturnRequestAddress get address;

  @BuiltValueField(wireName: r'address_id')
  int get addressId;

  @BuiltValueField(wireName: r'created_at')
  DateTime get createdAt;

  @BuiltValueField(wireName: r'fee')
  ReturnShippingFee? get fee;

  @BuiltValueField(wireName: r'id')
  int get id;

  @BuiltValueField(wireName: r'order_id')
  int get orderId;

  @BuiltValueField(wireName: r'payment')
  ReturnRequestPayment? get payment;

  @BuiltValueField(wireName: r'products')
  BuiltList<ReturnRequestProduct> get products;

  @BuiltValueField(wireName: r'products_count')
  int get productsCount;

  @BuiltValueField(wireName: r'shipment')
  ReturnShipment? get shipment;

  @BuiltValueField(wireName: r'status')
  ReturnRequestStatus get status;

  @BuiltValueField(wireName: r'total')
  num get total;

  @BuiltValueField(wireName: r'total_string')
  String get totalString;

  @BuiltValueField(wireName: r'updated_at')
  DateTime get updatedAt;

  ReturnRequestResponse._();

  factory ReturnRequestResponse([void updates(ReturnRequestResponseBuilder b)]) = _$ReturnRequestResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ReturnRequestResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ReturnRequestResponse> get serializer => _$ReturnRequestResponseSerializer();
}

class _$ReturnRequestResponseSerializer implements PrimitiveSerializer<ReturnRequestResponse> {
  @override
  final Iterable<Type> types = const [ReturnRequestResponse, _$ReturnRequestResponse];

  @override
  final String wireName = r'ReturnRequestResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ReturnRequestResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'address';
    yield serializers.serialize(
      object.address,
      specifiedType: const FullType(ReturnRequestAddress),
    );
    yield r'address_id';
    yield serializers.serialize(
      object.addressId,
      specifiedType: const FullType(int),
    );
    yield r'created_at';
    yield serializers.serialize(
      object.createdAt,
      specifiedType: const FullType(DateTime),
    );
    if (object.fee != null) {
      yield r'fee';
      yield serializers.serialize(
        object.fee,
        specifiedType: const FullType(ReturnShippingFee),
      );
    }
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(int),
    );
    yield r'order_id';
    yield serializers.serialize(
      object.orderId,
      specifiedType: const FullType(int),
    );
    if (object.payment != null) {
      yield r'payment';
      yield serializers.serialize(
        object.payment,
        specifiedType: const FullType(ReturnRequestPayment),
      );
    }
    yield r'products';
    yield serializers.serialize(
      object.products,
      specifiedType: const FullType(BuiltList, [FullType(ReturnRequestProduct)]),
    );
    yield r'products_count';
    yield serializers.serialize(
      object.productsCount,
      specifiedType: const FullType(int),
    );
    if (object.shipment != null) {
      yield r'shipment';
      yield serializers.serialize(
        object.shipment,
        specifiedType: const FullType(ReturnShipment),
      );
    }
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(ReturnRequestStatus),
    );
    yield r'total';
    yield serializers.serialize(
      object.total,
      specifiedType: const FullType(num),
    );
    yield r'total_string';
    yield serializers.serialize(
      object.totalString,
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
    ReturnRequestResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ReturnRequestResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'address':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ReturnRequestAddress),
          ) as ReturnRequestAddress;
          result.address.replace(valueDes);
          break;
        case r'address_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.addressId = valueDes;
          break;
        case r'created_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.createdAt = valueDes;
          break;
        case r'fee':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ReturnShippingFee),
          ) as ReturnShippingFee;
          result.fee.replace(valueDes);
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.id = valueDes;
          break;
        case r'order_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.orderId = valueDes;
          break;
        case r'payment':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ReturnRequestPayment),
          ) as ReturnRequestPayment;
          result.payment.replace(valueDes);
          break;
        case r'products':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(ReturnRequestProduct)]),
          ) as BuiltList<ReturnRequestProduct>;
          result.products.replace(valueDes);
          break;
        case r'products_count':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.productsCount = valueDes;
          break;
        case r'shipment':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ReturnShipment),
          ) as ReturnShipment;
          result.shipment.replace(valueDes);
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ReturnRequestStatus),
          ) as ReturnRequestStatus;
          result.status.replace(valueDes);
          break;
        case r'total':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.total = valueDes;
          break;
        case r'total_string':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.totalString = valueDes;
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
  ReturnRequestResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ReturnRequestResponseBuilder();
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

