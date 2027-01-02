//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'emkan_order_status_response.g.dart';

/// EmkanOrderStatusResponse
///
/// Properties:
/// * [status] 
@BuiltValue()
abstract class EmkanOrderStatusResponse implements Built<EmkanOrderStatusResponse, EmkanOrderStatusResponseBuilder> {
  @BuiltValueField(wireName: r'status')
  EmkanOrderStatusResponseStatusEnum get status;
  // enum statusEnum {  waiting,  placed,  };

  EmkanOrderStatusResponse._();

  factory EmkanOrderStatusResponse([void updates(EmkanOrderStatusResponseBuilder b)]) = _$EmkanOrderStatusResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(EmkanOrderStatusResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<EmkanOrderStatusResponse> get serializer => _$EmkanOrderStatusResponseSerializer();
}

class _$EmkanOrderStatusResponseSerializer implements PrimitiveSerializer<EmkanOrderStatusResponse> {
  @override
  final Iterable<Type> types = const [EmkanOrderStatusResponse, _$EmkanOrderStatusResponse];

  @override
  final String wireName = r'EmkanOrderStatusResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    EmkanOrderStatusResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(EmkanOrderStatusResponseStatusEnum),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    EmkanOrderStatusResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required EmkanOrderStatusResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(EmkanOrderStatusResponseStatusEnum),
          ) as EmkanOrderStatusResponseStatusEnum;
          result.status = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  EmkanOrderStatusResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = EmkanOrderStatusResponseBuilder();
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

class EmkanOrderStatusResponseStatusEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'waiting')
  static const EmkanOrderStatusResponseStatusEnum waiting = _$emkanOrderStatusResponseStatusEnum_waiting;
  @BuiltValueEnumConst(wireName: r'placed')
  static const EmkanOrderStatusResponseStatusEnum placed = _$emkanOrderStatusResponseStatusEnum_placed;

  static Serializer<EmkanOrderStatusResponseStatusEnum> get serializer => _$emkanOrderStatusResponseStatusEnumSerializer;

  const EmkanOrderStatusResponseStatusEnum._(String name): super(name);

  static BuiltSet<EmkanOrderStatusResponseStatusEnum> get values => _$emkanOrderStatusResponseStatusEnumValues;
  static EmkanOrderStatusResponseStatusEnum valueOf(String name) => _$emkanOrderStatusResponseStatusEnumValueOf(name);
}

