//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'mazeed.g.dart';

/// Mazeed
///
/// Properties:
/// * [displayPlaces] 
/// * [settings] 
@BuiltValue()
abstract class Mazeed implements Built<Mazeed, MazeedBuilder> {
  @BuiltValueField(wireName: r'display_places')
  BuiltMap<String, JsonObject?> get displayPlaces;

  @BuiltValueField(wireName: r'settings')
  BuiltMap<String, JsonObject?> get settings;

  Mazeed._();

  factory Mazeed([void updates(MazeedBuilder b)]) = _$Mazeed;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(MazeedBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<Mazeed> get serializer => _$MazeedSerializer();
}

class _$MazeedSerializer implements PrimitiveSerializer<Mazeed> {
  @override
  final Iterable<Type> types = const [Mazeed, _$Mazeed];

  @override
  final String wireName = r'Mazeed';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    Mazeed object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'display_places';
    yield serializers.serialize(
      object.displayPlaces,
      specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
    );
    yield r'settings';
    yield serializers.serialize(
      object.settings,
      specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    Mazeed object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required MazeedBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'display_places':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>;
          result.displayPlaces.replace(valueDes);
          break;
        case r'settings':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>;
          result.settings.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  Mazeed deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = MazeedBuilder();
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

