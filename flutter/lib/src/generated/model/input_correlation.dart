//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'input_correlation.g.dart';

/// InputCorrelation
///
/// Properties:
/// * [id] 
/// * [match] 
@BuiltValue()
abstract class InputCorrelation implements Built<InputCorrelation, InputCorrelationBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'match')
  InputCorrelationMatchEnum get match;
  // enum matchEnum {  exact,  featured,  };

  InputCorrelation._();

  factory InputCorrelation([void updates(InputCorrelationBuilder b)]) = _$InputCorrelation;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(InputCorrelationBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<InputCorrelation> get serializer => _$InputCorrelationSerializer();
}

class _$InputCorrelationSerializer implements PrimitiveSerializer<InputCorrelation> {
  @override
  final Iterable<Type> types = const [InputCorrelation, _$InputCorrelation];

  @override
  final String wireName = r'InputCorrelation';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    InputCorrelation object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'match';
    yield serializers.serialize(
      object.match,
      specifiedType: const FullType(InputCorrelationMatchEnum),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    InputCorrelation object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required InputCorrelationBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'match':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(InputCorrelationMatchEnum),
          ) as InputCorrelationMatchEnum;
          result.match = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  InputCorrelation deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = InputCorrelationBuilder();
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

class InputCorrelationMatchEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'exact')
  static const InputCorrelationMatchEnum exact = _$inputCorrelationMatchEnum_exact;
  @BuiltValueEnumConst(wireName: r'featured')
  static const InputCorrelationMatchEnum featured = _$inputCorrelationMatchEnum_featured;

  static Serializer<InputCorrelationMatchEnum> get serializer => _$inputCorrelationMatchEnumSerializer;

  const InputCorrelationMatchEnum._(String name): super(name);

  static BuiltSet<InputCorrelationMatchEnum> get values => _$inputCorrelationMatchEnumValues;
  static InputCorrelationMatchEnum valueOf(String name) => _$inputCorrelationMatchEnumValueOf(name);
}

