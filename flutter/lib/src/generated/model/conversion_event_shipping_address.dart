//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/conversion_event_address_meta.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'conversion_event_shipping_address.g.dart';

/// ConversionEventShippingAddress
///
/// Properties:
/// * [meta] 
@BuiltValue()
abstract class ConversionEventShippingAddress implements Built<ConversionEventShippingAddress, ConversionEventShippingAddressBuilder> {
  @BuiltValueField(wireName: r'meta')
  ConversionEventAddressMeta? get meta;

  ConversionEventShippingAddress._();

  factory ConversionEventShippingAddress([void updates(ConversionEventShippingAddressBuilder b)]) = _$ConversionEventShippingAddress;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ConversionEventShippingAddressBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ConversionEventShippingAddress> get serializer => _$ConversionEventShippingAddressSerializer();
}

class _$ConversionEventShippingAddressSerializer implements PrimitiveSerializer<ConversionEventShippingAddress> {
  @override
  final Iterable<Type> types = const [ConversionEventShippingAddress, _$ConversionEventShippingAddress];

  @override
  final String wireName = r'ConversionEventShippingAddress';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ConversionEventShippingAddress object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.meta != null) {
      yield r'meta';
      yield serializers.serialize(
        object.meta,
        specifiedType: const FullType(ConversionEventAddressMeta),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ConversionEventShippingAddress object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ConversionEventShippingAddressBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'meta':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ConversionEventAddressMeta),
          ) as ConversionEventAddressMeta;
          result.meta.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ConversionEventShippingAddress deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ConversionEventShippingAddressBuilder();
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

