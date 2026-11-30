//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/locations_models_shipping_method.dart';
import 'package:zid_mobile_sdks/src/generated/model/storefront_models_city.dart';
import 'package:zid_mobile_sdks/src/generated/model/point.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'fulfillment_inventory.g.dart';

/// FulfillmentInventory
///
/// Properties:
/// * [city] 
/// * [coordinates] 
/// * [distanceM] 
/// * [district] 
/// * [fullAddress] 
/// * [id] 
/// * [name] 
/// * [shippingMethod] 
/// * [shortAddress] 
/// * [street] 
@BuiltValue()
abstract class FulfillmentInventory implements Built<FulfillmentInventory, FulfillmentInventoryBuilder> {
  @BuiltValueField(wireName: r'city')
  StorefrontModelsCity? get city;

  @BuiltValueField(wireName: r'coordinates')
  Point? get coordinates;

  @BuiltValueField(wireName: r'distance_m')
  num? get distanceM;

  @BuiltValueField(wireName: r'district')
  String? get district;

  @BuiltValueField(wireName: r'full_address')
  String? get fullAddress;

  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'name')
  String? get name;

  @BuiltValueField(wireName: r'shipping_method')
  LocationsModelsShippingMethod? get shippingMethod;

  @BuiltValueField(wireName: r'short_address')
  String? get shortAddress;

  @BuiltValueField(wireName: r'street')
  String? get street;

  FulfillmentInventory._();

  factory FulfillmentInventory([void updates(FulfillmentInventoryBuilder b)]) = _$FulfillmentInventory;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(FulfillmentInventoryBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<FulfillmentInventory> get serializer => _$FulfillmentInventorySerializer();
}

class _$FulfillmentInventorySerializer implements PrimitiveSerializer<FulfillmentInventory> {
  @override
  final Iterable<Type> types = const [FulfillmentInventory, _$FulfillmentInventory];

  @override
  final String wireName = r'FulfillmentInventory';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    FulfillmentInventory object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.city != null) {
      yield r'city';
      yield serializers.serialize(
        object.city,
        specifiedType: const FullType(StorefrontModelsCity),
      );
    }
    if (object.coordinates != null) {
      yield r'coordinates';
      yield serializers.serialize(
        object.coordinates,
        specifiedType: const FullType(Point),
      );
    }
    if (object.distanceM != null) {
      yield r'distance_m';
      yield serializers.serialize(
        object.distanceM,
        specifiedType: const FullType.nullable(num),
      );
    }
    if (object.district != null) {
      yield r'district';
      yield serializers.serialize(
        object.district,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.fullAddress != null) {
      yield r'full_address';
      yield serializers.serialize(
        object.fullAddress,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.shippingMethod != null) {
      yield r'shipping_method';
      yield serializers.serialize(
        object.shippingMethod,
        specifiedType: const FullType(LocationsModelsShippingMethod),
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
    FulfillmentInventory object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required FulfillmentInventoryBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'city':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(StorefrontModelsCity),
          ) as StorefrontModelsCity;
          result.city.replace(valueDes);
          break;
        case r'coordinates':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Point),
          ) as Point;
          result.coordinates.replace(valueDes);
          break;
        case r'distance_m':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.distanceM = valueDes;
          break;
        case r'district':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.district = valueDes;
          break;
        case r'full_address':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.fullAddress = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.name = valueDes;
          break;
        case r'shipping_method':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(LocationsModelsShippingMethod),
          ) as LocationsModelsShippingMethod;
          result.shippingMethod.replace(valueDes);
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
  FulfillmentInventory deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = FulfillmentInventoryBuilder();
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

