//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:zid_mobile_sdks/src/generated/model/choice_metadata.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'attribute.g.dart';

/// Attribute
///
/// Properties:
/// * [choices] 
/// * [choicesMetadata] 
/// * [id] 
/// * [name] 
/// * [slug] 
@BuiltValue()
abstract class Attribute implements Built<Attribute, AttributeBuilder> {
  @BuiltValueField(wireName: r'choices')
  BuiltList<String> get choices;

  @BuiltValueField(wireName: r'choices_metadata')
  BuiltMap<String, ChoiceMetadata>? get choicesMetadata;

  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'slug')
  String get slug;

  Attribute._();

  factory Attribute([void updates(AttributeBuilder b)]) = _$Attribute;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AttributeBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<Attribute> get serializer => _$AttributeSerializer();
}

class _$AttributeSerializer implements PrimitiveSerializer<Attribute> {
  @override
  final Iterable<Type> types = const [Attribute, _$Attribute];

  @override
  final String wireName = r'Attribute';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    Attribute object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'choices';
    yield serializers.serialize(
      object.choices,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
    if (object.choicesMetadata != null) {
      yield r'choices_metadata';
      yield serializers.serialize(
        object.choicesMetadata,
        specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType(ChoiceMetadata)]),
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
    yield r'slug';
    yield serializers.serialize(
      object.slug,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    Attribute object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AttributeBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'choices':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.choices.replace(valueDes);
          break;
        case r'choices_metadata':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType(ChoiceMetadata)]),
          ) as BuiltMap<String, ChoiceMetadata>?;
          if (valueDes == null) continue;
          result.choicesMetadata.replace(valueDes);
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
        case r'slug':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.slug = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  Attribute deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AttributeBuilder();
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

