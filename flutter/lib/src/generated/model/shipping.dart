//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/customer_models_shipping_method.dart';
import 'package:zid_mobile_sdks/src/generated/model/shipping_address.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'shipping.g.dart';

/// Shipping
///
/// Properties:
/// * [address] 
/// * [method] 
@BuiltValue()
abstract class Shipping implements Built<Shipping, ShippingBuilder> {
  @BuiltValueField(wireName: r'address')
  ShippingAddress? get address;

  @BuiltValueField(wireName: r'method')
  CustomerModelsShippingMethod get method;

  Shipping._();

  factory Shipping([void updates(ShippingBuilder b)]) = _$Shipping;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ShippingBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<Shipping> get serializer => _$ShippingSerializer();
}

class _$ShippingSerializer implements PrimitiveSerializer<Shipping> {
  @override
  final Iterable<Type> types = const [Shipping, _$Shipping];

  @override
  final String wireName = r'Shipping';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    Shipping object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.address != null) {
      yield r'address';
      yield serializers.serialize(
        object.address,
        specifiedType: const FullType(ShippingAddress),
      );
    }
    yield r'method';
    yield serializers.serialize(
      object.method,
      specifiedType: const FullType(CustomerModelsShippingMethod),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    Shipping object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ShippingBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'address':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ShippingAddress),
          ) as ShippingAddress;
          result.address.replace(valueDes);
          break;
        case r'method':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(CustomerModelsShippingMethod),
          ) as CustomerModelsShippingMethod;
          result.method.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  Shipping deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ShippingBuilder();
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

