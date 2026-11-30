//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/conversion_event_customer.dart';
import 'package:built_collection/built_collection.dart';
import 'package:zid_mobile_sdks/src/generated/model/conversion_event_shipping.dart';
import 'package:zid_mobile_sdks/src/generated/model/conversion_event_product.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'conversion_event_order.g.dart';

/// ConversionEventOrder
///
/// Properties:
/// * [currencyCode] 
/// * [customer] 
/// * [hasDifferentConsignee] 
/// * [id] 
/// * [isGuestCustomer] 
/// * [orderTotal] 
/// * [products] 
/// * [shipping] 
@BuiltValue()
abstract class ConversionEventOrder implements Built<ConversionEventOrder, ConversionEventOrderBuilder> {
  @BuiltValueField(wireName: r'currency_code')
  String? get currencyCode;

  @BuiltValueField(wireName: r'customer')
  ConversionEventCustomer? get customer;

  @BuiltValueField(wireName: r'has_different_consignee')
  bool? get hasDifferentConsignee;

  @BuiltValueField(wireName: r'id')
  JsonObject? get id;

  @BuiltValueField(wireName: r'is_guest_customer')
  bool? get isGuestCustomer;

  @BuiltValueField(wireName: r'order_total')
  num? get orderTotal;

  @BuiltValueField(wireName: r'products')
  BuiltList<ConversionEventProduct>? get products;

  @BuiltValueField(wireName: r'shipping')
  ConversionEventShipping? get shipping;

  ConversionEventOrder._();

  factory ConversionEventOrder([void updates(ConversionEventOrderBuilder b)]) = _$ConversionEventOrder;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ConversionEventOrderBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ConversionEventOrder> get serializer => _$ConversionEventOrderSerializer();
}

class _$ConversionEventOrderSerializer implements PrimitiveSerializer<ConversionEventOrder> {
  @override
  final Iterable<Type> types = const [ConversionEventOrder, _$ConversionEventOrder];

  @override
  final String wireName = r'ConversionEventOrder';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ConversionEventOrder object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.currencyCode != null) {
      yield r'currency_code';
      yield serializers.serialize(
        object.currencyCode,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.customer != null) {
      yield r'customer';
      yield serializers.serialize(
        object.customer,
        specifiedType: const FullType(ConversionEventCustomer),
      );
    }
    if (object.hasDifferentConsignee != null) {
      yield r'has_different_consignee';
      yield serializers.serialize(
        object.hasDifferentConsignee,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType.nullable(JsonObject),
      );
    }
    if (object.isGuestCustomer != null) {
      yield r'is_guest_customer';
      yield serializers.serialize(
        object.isGuestCustomer,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.orderTotal != null) {
      yield r'order_total';
      yield serializers.serialize(
        object.orderTotal,
        specifiedType: const FullType.nullable(num),
      );
    }
    if (object.products != null) {
      yield r'products';
      yield serializers.serialize(
        object.products,
        specifiedType: const FullType(BuiltList, [FullType(ConversionEventProduct)]),
      );
    }
    if (object.shipping != null) {
      yield r'shipping';
      yield serializers.serialize(
        object.shipping,
        specifiedType: const FullType(ConversionEventShipping),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ConversionEventOrder object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ConversionEventOrderBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'currency_code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.currencyCode = valueDes;
          break;
        case r'customer':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ConversionEventCustomer),
          ) as ConversionEventCustomer;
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
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
          result.id = valueDes;
          break;
        case r'is_guest_customer':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isGuestCustomer = valueDes;
          break;
        case r'order_total':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.orderTotal = valueDes;
          break;
        case r'products':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(ConversionEventProduct)]),
          ) as BuiltList<ConversionEventProduct>;
          result.products.replace(valueDes);
          break;
        case r'shipping':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ConversionEventShipping),
          ) as ConversionEventShipping;
          result.shipping.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ConversionEventOrder deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ConversionEventOrderBuilder();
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

