//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'return_shipment_courier.g.dart';

/// ReturnShipmentCourier
///
/// Properties:
/// * [logo] 
/// * [name] 
@BuiltValue()
abstract class ReturnShipmentCourier implements Built<ReturnShipmentCourier, ReturnShipmentCourierBuilder> {
  @BuiltValueField(wireName: r'logo')
  String get logo;

  @BuiltValueField(wireName: r'name')
  String get name;

  ReturnShipmentCourier._();

  factory ReturnShipmentCourier([void updates(ReturnShipmentCourierBuilder b)]) = _$ReturnShipmentCourier;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ReturnShipmentCourierBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ReturnShipmentCourier> get serializer => _$ReturnShipmentCourierSerializer();
}

class _$ReturnShipmentCourierSerializer implements PrimitiveSerializer<ReturnShipmentCourier> {
  @override
  final Iterable<Type> types = const [ReturnShipmentCourier, _$ReturnShipmentCourier];

  @override
  final String wireName = r'ReturnShipmentCourier';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ReturnShipmentCourier object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'logo';
    yield serializers.serialize(
      object.logo,
      specifiedType: const FullType(String),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ReturnShipmentCourier object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ReturnShipmentCourierBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'logo':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.logo = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ReturnShipmentCourier deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ReturnShipmentCourierBuilder();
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

