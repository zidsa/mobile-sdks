//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'passkey_setup_availability_response.g.dart';

/// PasskeySetupAvailabilityResponse
///
/// Properties:
/// * [available] 
/// * [customerId] 
@BuiltValue()
abstract class PasskeySetupAvailabilityResponse implements Built<PasskeySetupAvailabilityResponse, PasskeySetupAvailabilityResponseBuilder> {
  @BuiltValueField(wireName: r'available')
  bool get available;

  @BuiltValueField(wireName: r'customer_id')
  int? get customerId;

  PasskeySetupAvailabilityResponse._();

  factory PasskeySetupAvailabilityResponse([void updates(PasskeySetupAvailabilityResponseBuilder b)]) = _$PasskeySetupAvailabilityResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PasskeySetupAvailabilityResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PasskeySetupAvailabilityResponse> get serializer => _$PasskeySetupAvailabilityResponseSerializer();
}

class _$PasskeySetupAvailabilityResponseSerializer implements PrimitiveSerializer<PasskeySetupAvailabilityResponse> {
  @override
  final Iterable<Type> types = const [PasskeySetupAvailabilityResponse, _$PasskeySetupAvailabilityResponse];

  @override
  final String wireName = r'PasskeySetupAvailabilityResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PasskeySetupAvailabilityResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'available';
    yield serializers.serialize(
      object.available,
      specifiedType: const FullType(bool),
    );
    if (object.customerId != null) {
      yield r'customer_id';
      yield serializers.serialize(
        object.customerId,
        specifiedType: const FullType.nullable(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    PasskeySetupAvailabilityResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PasskeySetupAvailabilityResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'available':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.available = valueDes;
          break;
        case r'customer_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.customerId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PasskeySetupAvailabilityResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PasskeySetupAvailabilityResponseBuilder();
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

