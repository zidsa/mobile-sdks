//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'selected_option.g.dart';

/// SelectedOption
///
/// Properties:
/// * [label] 
/// * [name] 
@BuiltValue()
abstract class SelectedOption implements Built<SelectedOption, SelectedOptionBuilder> {
  @BuiltValueField(wireName: r'label')
  String get label;

  @BuiltValueField(wireName: r'name')
  String get name;

  SelectedOption._();

  factory SelectedOption([void updates(SelectedOptionBuilder b)]) = _$SelectedOption;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SelectedOptionBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SelectedOption> get serializer => _$SelectedOptionSerializer();
}

class _$SelectedOptionSerializer implements PrimitiveSerializer<SelectedOption> {
  @override
  final Iterable<Type> types = const [SelectedOption, _$SelectedOption];

  @override
  final String wireName = r'SelectedOption';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SelectedOption object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'label';
    yield serializers.serialize(
      object.label,
      specifiedType: const FullType(String),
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
    SelectedOption object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SelectedOptionBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.label = valueDes;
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
  SelectedOption deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SelectedOptionBuilder();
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

