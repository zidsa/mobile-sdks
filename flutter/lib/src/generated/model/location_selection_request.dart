//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'location_selection_request.g.dart';

/// LocationSelectionRequest
///
/// Properties:
/// * [cityId] 
/// * [latitude] 
/// * [longitude] 
@BuiltValue()
abstract class LocationSelectionRequest implements Built<LocationSelectionRequest, LocationSelectionRequestBuilder> {
  @BuiltValueField(wireName: r'city_id')
  int get cityId;

  @BuiltValueField(wireName: r'latitude')
  num? get latitude;

  @BuiltValueField(wireName: r'longitude')
  num? get longitude;

  LocationSelectionRequest._();

  factory LocationSelectionRequest([void updates(LocationSelectionRequestBuilder b)]) = _$LocationSelectionRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(LocationSelectionRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<LocationSelectionRequest> get serializer => _$LocationSelectionRequestSerializer();
}

class _$LocationSelectionRequestSerializer implements PrimitiveSerializer<LocationSelectionRequest> {
  @override
  final Iterable<Type> types = const [LocationSelectionRequest, _$LocationSelectionRequest];

  @override
  final String wireName = r'LocationSelectionRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    LocationSelectionRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'city_id';
    yield serializers.serialize(
      object.cityId,
      specifiedType: const FullType(int),
    );
    if (object.latitude != null) {
      yield r'latitude';
      yield serializers.serialize(
        object.latitude,
        specifiedType: const FullType.nullable(num),
      );
    }
    if (object.longitude != null) {
      yield r'longitude';
      yield serializers.serialize(
        object.longitude,
        specifiedType: const FullType.nullable(num),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    LocationSelectionRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required LocationSelectionRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'city_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.cityId = valueDes;
          break;
        case r'latitude':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.latitude = valueDes;
          break;
        case r'longitude':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.longitude = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  LocationSelectionRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = LocationSelectionRequestBuilder();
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

