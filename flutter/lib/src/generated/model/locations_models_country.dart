//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:zid_mobile_sdks/src/generated/model/country_flags.dart';
import 'package:zid_mobile_sdks/src/generated/model/locations_models_city.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'locations_models_country.g.dart';

/// LocationsModelsCountry
///
/// Properties:
/// * [cities] 
/// * [code] 
/// * [countryCode] 
/// * [flagIcon] 
/// * [flags] 
/// * [id] 
/// * [name] 
@BuiltValue()
abstract class LocationsModelsCountry implements Built<LocationsModelsCountry, LocationsModelsCountryBuilder> {
  @BuiltValueField(wireName: r'cities')
  BuiltList<LocationsModelsCity>? get cities;

  @BuiltValueField(wireName: r'code')
  String get code;

  @BuiltValueField(wireName: r'country_code')
  String? get countryCode;

  @BuiltValueField(wireName: r'flag_icon')
  String? get flagIcon;

  @BuiltValueField(wireName: r'flags')
  CountryFlags get flags;

  @BuiltValueField(wireName: r'id')
  int get id;

  @BuiltValueField(wireName: r'name')
  String get name;

  LocationsModelsCountry._();

  factory LocationsModelsCountry([void updates(LocationsModelsCountryBuilder b)]) = _$LocationsModelsCountry;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(LocationsModelsCountryBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<LocationsModelsCountry> get serializer => _$LocationsModelsCountrySerializer();
}

class _$LocationsModelsCountrySerializer implements PrimitiveSerializer<LocationsModelsCountry> {
  @override
  final Iterable<Type> types = const [LocationsModelsCountry, _$LocationsModelsCountry];

  @override
  final String wireName = r'LocationsModelsCountry';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    LocationsModelsCountry object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.cities != null) {
      yield r'cities';
      yield serializers.serialize(
        object.cities,
        specifiedType: const FullType.nullable(BuiltList, [FullType(LocationsModelsCity)]),
      );
    }
    yield r'code';
    yield serializers.serialize(
      object.code,
      specifiedType: const FullType(String),
    );
    if (object.countryCode != null) {
      yield r'country_code';
      yield serializers.serialize(
        object.countryCode,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.flagIcon != null) {
      yield r'flag_icon';
      yield serializers.serialize(
        object.flagIcon,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'flags';
    yield serializers.serialize(
      object.flags,
      specifiedType: const FullType(CountryFlags),
    );
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(int),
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
    LocationsModelsCountry object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required LocationsModelsCountryBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'cities':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(LocationsModelsCity)]),
          ) as BuiltList<LocationsModelsCity>?;
          if (valueDes == null) continue;
          result.cities.replace(valueDes);
          break;
        case r'code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.code = valueDes;
          break;
        case r'country_code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.countryCode = valueDes;
          break;
        case r'flag_icon':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.flagIcon = valueDes;
          break;
        case r'flags':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(CountryFlags),
          ) as CountryFlags;
          result.flags.replace(valueDes);
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.id = valueDes;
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
  LocationsModelsCountry deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = LocationsModelsCountryBuilder();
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

