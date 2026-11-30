//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'conversion_event_address_meta.g.dart';

/// ConversionEventAddressMeta
///
/// Properties:
/// * [postcode] 
@BuiltValue()
abstract class ConversionEventAddressMeta implements Built<ConversionEventAddressMeta, ConversionEventAddressMetaBuilder> {
  @BuiltValueField(wireName: r'postcode')
  String? get postcode;

  ConversionEventAddressMeta._();

  factory ConversionEventAddressMeta([void updates(ConversionEventAddressMetaBuilder b)]) = _$ConversionEventAddressMeta;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ConversionEventAddressMetaBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ConversionEventAddressMeta> get serializer => _$ConversionEventAddressMetaSerializer();
}

class _$ConversionEventAddressMetaSerializer implements PrimitiveSerializer<ConversionEventAddressMeta> {
  @override
  final Iterable<Type> types = const [ConversionEventAddressMeta, _$ConversionEventAddressMeta];

  @override
  final String wireName = r'ConversionEventAddressMeta';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ConversionEventAddressMeta object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.postcode != null) {
      yield r'postcode';
      yield serializers.serialize(
        object.postcode,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ConversionEventAddressMeta object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ConversionEventAddressMetaBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'postcode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.postcode = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ConversionEventAddressMeta deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ConversionEventAddressMetaBuilder();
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

