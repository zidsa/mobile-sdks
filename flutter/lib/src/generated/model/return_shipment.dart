//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/return_shipment_status.dart';
import 'package:zid_mobile_sdks/src/generated/model/return_shipment_courier.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'return_shipment.g.dart';

/// The return pickup; ``status`` is null while the shipment has none yet.
///
/// Properties:
/// * [courier] 
/// * [status] 
/// * [trackingNumber] 
/// * [trackingUrl] 
@BuiltValue()
abstract class ReturnShipment implements Built<ReturnShipment, ReturnShipmentBuilder> {
  @BuiltValueField(wireName: r'courier')
  ReturnShipmentCourier get courier;

  @BuiltValueField(wireName: r'status')
  ReturnShipmentStatus? get status;

  @BuiltValueField(wireName: r'tracking_number')
  String get trackingNumber;

  @BuiltValueField(wireName: r'tracking_url')
  String get trackingUrl;

  ReturnShipment._();

  factory ReturnShipment([void updates(ReturnShipmentBuilder b)]) = _$ReturnShipment;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ReturnShipmentBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ReturnShipment> get serializer => _$ReturnShipmentSerializer();
}

class _$ReturnShipmentSerializer implements PrimitiveSerializer<ReturnShipment> {
  @override
  final Iterable<Type> types = const [ReturnShipment, _$ReturnShipment];

  @override
  final String wireName = r'ReturnShipment';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ReturnShipment object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'courier';
    yield serializers.serialize(
      object.courier,
      specifiedType: const FullType(ReturnShipmentCourier),
    );
    if (object.status != null) {
      yield r'status';
      yield serializers.serialize(
        object.status,
        specifiedType: const FullType(ReturnShipmentStatus),
      );
    }
    yield r'tracking_number';
    yield serializers.serialize(
      object.trackingNumber,
      specifiedType: const FullType(String),
    );
    yield r'tracking_url';
    yield serializers.serialize(
      object.trackingUrl,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ReturnShipment object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ReturnShipmentBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'courier':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ReturnShipmentCourier),
          ) as ReturnShipmentCourier;
          result.courier.replace(valueDes);
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ReturnShipmentStatus),
          ) as ReturnShipmentStatus;
          result.status.replace(valueDes);
          break;
        case r'tracking_number':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.trackingNumber = valueDes;
          break;
        case r'tracking_url':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.trackingUrl = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ReturnShipment deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ReturnShipmentBuilder();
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

