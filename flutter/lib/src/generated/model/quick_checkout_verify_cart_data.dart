//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'quick_checkout_verify_cart_data.g.dart';

/// QuickCheckoutVerifyCartData
///
/// Properties:
/// * [cartOrder] 
/// * [paymentGatewayPayload] 
@BuiltValue()
abstract class QuickCheckoutVerifyCartData implements Built<QuickCheckoutVerifyCartData, QuickCheckoutVerifyCartDataBuilder> {
  @BuiltValueField(wireName: r'cart_order')
  BuiltMap<String, JsonObject?>? get cartOrder;

  @BuiltValueField(wireName: r'payment_gateway_payload')
  JsonObject? get paymentGatewayPayload;

  QuickCheckoutVerifyCartData._();

  factory QuickCheckoutVerifyCartData([void updates(QuickCheckoutVerifyCartDataBuilder b)]) = _$QuickCheckoutVerifyCartData;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(QuickCheckoutVerifyCartDataBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<QuickCheckoutVerifyCartData> get serializer => _$QuickCheckoutVerifyCartDataSerializer();
}

class _$QuickCheckoutVerifyCartDataSerializer implements PrimitiveSerializer<QuickCheckoutVerifyCartData> {
  @override
  final Iterable<Type> types = const [QuickCheckoutVerifyCartData, _$QuickCheckoutVerifyCartData];

  @override
  final String wireName = r'QuickCheckoutVerifyCartData';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    QuickCheckoutVerifyCartData object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.cartOrder != null) {
      yield r'cart_order';
      yield serializers.serialize(
        object.cartOrder,
        specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
      );
    }
    if (object.paymentGatewayPayload != null) {
      yield r'payment_gateway_payload';
      yield serializers.serialize(
        object.paymentGatewayPayload,
        specifiedType: const FullType.nullable(JsonObject),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    QuickCheckoutVerifyCartData object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required QuickCheckoutVerifyCartDataBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'cart_order':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>?;
          if (valueDes == null) continue;
          result.cartOrder.replace(valueDes);
          break;
        case r'payment_gateway_payload':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
          result.paymentGatewayPayload = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  QuickCheckoutVerifyCartData deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = QuickCheckoutVerifyCartDataBuilder();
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

