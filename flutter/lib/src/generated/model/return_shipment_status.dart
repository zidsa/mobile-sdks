//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'return_shipment_status.g.dart';

/// The shipment's status; ``name`` is Backend's translated label.
///
/// Properties:
/// * [code] 
/// * [name] 
@BuiltValue()
abstract class ReturnShipmentStatus implements Built<ReturnShipmentStatus, ReturnShipmentStatusBuilder> {
  @BuiltValueField(wireName: r'code')
  String get code;

  @BuiltValueField(wireName: r'name')
  String get name;

  ReturnShipmentStatus._();

  factory ReturnShipmentStatus([void updates(ReturnShipmentStatusBuilder b)]) = _$ReturnShipmentStatus;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ReturnShipmentStatusBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ReturnShipmentStatus> get serializer => _$ReturnShipmentStatusSerializer();
}

class _$ReturnShipmentStatusSerializer implements PrimitiveSerializer<ReturnShipmentStatus> {
  @override
  final Iterable<Type> types = const [ReturnShipmentStatus, _$ReturnShipmentStatus];

  @override
  final String wireName = r'ReturnShipmentStatus';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ReturnShipmentStatus object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'code';
    yield serializers.serialize(
      object.code,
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
    ReturnShipmentStatus object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ReturnShipmentStatusBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.code = valueDes;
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
  ReturnShipmentStatus deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ReturnShipmentStatusBuilder();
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

