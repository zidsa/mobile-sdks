//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'locations_models_shipping_method.g.dart';

/// LocationsModelsShippingMethod
///
/// Properties:
/// * [description] 
/// * [id] 
/// * [name] 
@BuiltValue()
abstract class LocationsModelsShippingMethod implements Built<LocationsModelsShippingMethod, LocationsModelsShippingMethodBuilder> {
  @BuiltValueField(wireName: r'description')
  String? get description;

  @BuiltValueField(wireName: r'id')
  int? get id;

  @BuiltValueField(wireName: r'name')
  String? get name;

  LocationsModelsShippingMethod._();

  factory LocationsModelsShippingMethod([void updates(LocationsModelsShippingMethodBuilder b)]) = _$LocationsModelsShippingMethod;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(LocationsModelsShippingMethodBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<LocationsModelsShippingMethod> get serializer => _$LocationsModelsShippingMethodSerializer();
}

class _$LocationsModelsShippingMethodSerializer implements PrimitiveSerializer<LocationsModelsShippingMethod> {
  @override
  final Iterable<Type> types = const [LocationsModelsShippingMethod, _$LocationsModelsShippingMethod];

  @override
  final String wireName = r'LocationsModelsShippingMethod';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    LocationsModelsShippingMethod object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.description != null) {
      yield r'description';
      yield serializers.serialize(
        object.description,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    LocationsModelsShippingMethod object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required LocationsModelsShippingMethodBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'description':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.description = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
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
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  LocationsModelsShippingMethod deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = LocationsModelsShippingMethodBuilder();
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

