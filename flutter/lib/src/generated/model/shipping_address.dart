//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'shipping_address.g.dart';

/// ShippingAddress
///
/// Properties:
/// * [city] 
/// * [country] 
/// * [district] 
/// * [formattedAddress] 
/// * [shortAddress] 
/// * [street] 
@BuiltValue()
abstract class ShippingAddress implements Built<ShippingAddress, ShippingAddressBuilder> {
  @BuiltValueField(wireName: r'city')
  BuiltMap<String, JsonObject?> get city;

  @BuiltValueField(wireName: r'country')
  BuiltMap<String, JsonObject?> get country;

  @BuiltValueField(wireName: r'district')
  String? get district;

  @BuiltValueField(wireName: r'formatted_address')
  String? get formattedAddress;

  @BuiltValueField(wireName: r'short_address')
  String? get shortAddress;

  @BuiltValueField(wireName: r'street')
  String? get street;

  ShippingAddress._();

  factory ShippingAddress([void updates(ShippingAddressBuilder b)]) = _$ShippingAddress;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ShippingAddressBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ShippingAddress> get serializer => _$ShippingAddressSerializer();
}

class _$ShippingAddressSerializer implements PrimitiveSerializer<ShippingAddress> {
  @override
  final Iterable<Type> types = const [ShippingAddress, _$ShippingAddress];

  @override
  final String wireName = r'ShippingAddress';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ShippingAddress object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'city';
    yield serializers.serialize(
      object.city,
      specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
    );
    yield r'country';
    yield serializers.serialize(
      object.country,
      specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
    );
    if (object.district != null) {
      yield r'district';
      yield serializers.serialize(
        object.district,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.formattedAddress != null) {
      yield r'formatted_address';
      yield serializers.serialize(
        object.formattedAddress,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.shortAddress != null) {
      yield r'short_address';
      yield serializers.serialize(
        object.shortAddress,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.street != null) {
      yield r'street';
      yield serializers.serialize(
        object.street,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ShippingAddress object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ShippingAddressBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'city':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>;
          result.city.replace(valueDes);
          break;
        case r'country':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>;
          result.country.replace(valueDes);
          break;
        case r'district':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.district = valueDes;
          break;
        case r'formatted_address':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.formattedAddress = valueDes;
          break;
        case r'short_address':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.shortAddress = valueDes;
          break;
        case r'street':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.street = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ShippingAddress deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ShippingAddressBuilder();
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

