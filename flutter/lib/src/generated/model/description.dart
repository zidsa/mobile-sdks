//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'description.g.dart';

/// Description
///
/// Properties:
/// * [html] 
/// * [plain] 
@BuiltValue()
abstract class Description implements Built<Description, DescriptionBuilder> {
  @BuiltValueField(wireName: r'html')
  String? get html;

  @BuiltValueField(wireName: r'plain')
  String? get plain;

  Description._();

  factory Description([void updates(DescriptionBuilder b)]) = _$Description;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DescriptionBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<Description> get serializer => _$DescriptionSerializer();
}

class _$DescriptionSerializer implements PrimitiveSerializer<Description> {
  @override
  final Iterable<Type> types = const [Description, _$Description];

  @override
  final String wireName = r'Description';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    Description object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.html != null) {
      yield r'html';
      yield serializers.serialize(
        object.html,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.plain != null) {
      yield r'plain';
      yield serializers.serialize(
        object.plain,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    Description object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required DescriptionBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'html':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.html = valueDes;
          break;
        case r'plain':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.plain = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  Description deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DescriptionBuilder();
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

