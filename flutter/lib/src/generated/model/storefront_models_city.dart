//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:zid_mobile_sdks/src/generated/model/common_models_country.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'storefront_models_city.g.dart';

/// StorefrontModelsCity
///
/// Properties:
/// * [country] 
/// * [id] 
/// * [name] 
/// * [names] 
@BuiltValue()
abstract class StorefrontModelsCity implements Built<StorefrontModelsCity, StorefrontModelsCityBuilder> {
  @BuiltValueField(wireName: r'country')
  CommonModelsCountry get country;

  @BuiltValueField(wireName: r'id')
  int get id;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'names')
  BuiltMap<String, String>? get names;

  StorefrontModelsCity._();

  factory StorefrontModelsCity([void updates(StorefrontModelsCityBuilder b)]) = _$StorefrontModelsCity;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(StorefrontModelsCityBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<StorefrontModelsCity> get serializer => _$StorefrontModelsCitySerializer();
}

class _$StorefrontModelsCitySerializer implements PrimitiveSerializer<StorefrontModelsCity> {
  @override
  final Iterable<Type> types = const [StorefrontModelsCity, _$StorefrontModelsCity];

  @override
  final String wireName = r'StorefrontModelsCity';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    StorefrontModelsCity object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'country';
    yield serializers.serialize(
      object.country,
      specifiedType: const FullType(CommonModelsCountry),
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
    if (object.names != null) {
      yield r'names';
      yield serializers.serialize(
        object.names,
        specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType(String)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    StorefrontModelsCity object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required StorefrontModelsCityBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'country':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(CommonModelsCountry),
          ) as CommonModelsCountry;
          result.country.replace(valueDes);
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
        case r'names':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType(String)]),
          ) as BuiltMap<String, String>?;
          if (valueDes == null) continue;
          result.names.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  StorefrontModelsCity deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = StorefrontModelsCityBuilder();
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

