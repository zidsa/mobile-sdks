//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/conversion_event_shipping_address.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'conversion_event_shipping.g.dart';

/// ConversionEventShipping
///
/// Properties:
/// * [address] 
@BuiltValue()
abstract class ConversionEventShipping implements Built<ConversionEventShipping, ConversionEventShippingBuilder> {
  @BuiltValueField(wireName: r'address')
  ConversionEventShippingAddress? get address;

  ConversionEventShipping._();

  factory ConversionEventShipping([void updates(ConversionEventShippingBuilder b)]) = _$ConversionEventShipping;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ConversionEventShippingBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ConversionEventShipping> get serializer => _$ConversionEventShippingSerializer();
}

class _$ConversionEventShippingSerializer implements PrimitiveSerializer<ConversionEventShipping> {
  @override
  final Iterable<Type> types = const [ConversionEventShipping, _$ConversionEventShipping];

  @override
  final String wireName = r'ConversionEventShipping';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ConversionEventShipping object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.address != null) {
      yield r'address';
      yield serializers.serialize(
        object.address,
        specifiedType: const FullType(ConversionEventShippingAddress),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ConversionEventShipping object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ConversionEventShippingBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'address':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ConversionEventShippingAddress),
          ) as ConversionEventShippingAddress;
          result.address.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ConversionEventShipping deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ConversionEventShippingBuilder();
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

