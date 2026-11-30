//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'location_info.g.dart';

/// LocationInfo
///
/// Properties:
/// * [fullAddress] 
/// * [id] 
/// * [name] 
/// * [type] 
@BuiltValue()
abstract class LocationInfo implements Built<LocationInfo, LocationInfoBuilder> {
  @BuiltValueField(wireName: r'full_address')
  String? get fullAddress;

  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'type')
  String get type;

  LocationInfo._();

  factory LocationInfo([void updates(LocationInfoBuilder b)]) = _$LocationInfo;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(LocationInfoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<LocationInfo> get serializer => _$LocationInfoSerializer();
}

class _$LocationInfoSerializer implements PrimitiveSerializer<LocationInfo> {
  @override
  final Iterable<Type> types = const [LocationInfo, _$LocationInfo];

  @override
  final String wireName = r'LocationInfo';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    LocationInfo object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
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
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    yield r'type';
    yield serializers.serialize(
      object.type,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    LocationInfo object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required LocationInfoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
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
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.type = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  LocationInfo deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = LocationInfoBuilder();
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

