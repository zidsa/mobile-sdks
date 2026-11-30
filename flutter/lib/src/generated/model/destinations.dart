//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/locations_models_country.dart';
import 'package:built_collection/built_collection.dart';
import 'package:zid_mobile_sdks/src/generated/model/locations_models_city.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'destinations.g.dart';

/// Destinations
///
/// Properties:
/// * [countries] 
/// * [defaultCities] 
@BuiltValue()
abstract class Destinations implements Built<Destinations, DestinationsBuilder> {
  @BuiltValueField(wireName: r'countries')
  BuiltList<LocationsModelsCountry> get countries;

  @BuiltValueField(wireName: r'default_cities')
  BuiltMap<String, LocationsModelsCity>? get defaultCities;

  Destinations._();

  factory Destinations([void updates(DestinationsBuilder b)]) = _$Destinations;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DestinationsBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<Destinations> get serializer => _$DestinationsSerializer();
}

class _$DestinationsSerializer implements PrimitiveSerializer<Destinations> {
  @override
  final Iterable<Type> types = const [Destinations, _$Destinations];

  @override
  final String wireName = r'Destinations';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    Destinations object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'countries';
    yield serializers.serialize(
      object.countries,
      specifiedType: const FullType(BuiltList, [FullType(LocationsModelsCountry)]),
    );
    if (object.defaultCities != null) {
      yield r'default_cities';
      yield serializers.serialize(
        object.defaultCities,
        specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType(LocationsModelsCity)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    Destinations object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required DestinationsBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'countries':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(LocationsModelsCountry)]),
          ) as BuiltList<LocationsModelsCountry>;
          result.countries.replace(valueDes);
          break;
        case r'default_cities':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType(LocationsModelsCity)]),
          ) as BuiltMap<String, LocationsModelsCity>?;
          if (valueDes == null) continue;
          result.defaultCities.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  Destinations deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DestinationsBuilder();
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

