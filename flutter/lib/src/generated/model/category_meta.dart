//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'category_meta.g.dart';

/// CategoryMeta
///
/// Properties:
/// * [childs] 
/// * [parents] 
@BuiltValue()
abstract class CategoryMeta implements Built<CategoryMeta, CategoryMetaBuilder> {
  @BuiltValueField(wireName: r'childs')
  JsonObject? get childs;

  @BuiltValueField(wireName: r'parents')
  JsonObject? get parents;

  CategoryMeta._();

  factory CategoryMeta([void updates(CategoryMetaBuilder b)]) = _$CategoryMeta;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CategoryMetaBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CategoryMeta> get serializer => _$CategoryMetaSerializer();
}

class _$CategoryMetaSerializer implements PrimitiveSerializer<CategoryMeta> {
  @override
  final Iterable<Type> types = const [CategoryMeta, _$CategoryMeta];

  @override
  final String wireName = r'CategoryMeta';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CategoryMeta object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.childs != null) {
      yield r'childs';
      yield serializers.serialize(
        object.childs,
        specifiedType: const FullType.nullable(JsonObject),
      );
    }
    if (object.parents != null) {
      yield r'parents';
      yield serializers.serialize(
        object.parents,
        specifiedType: const FullType.nullable(JsonObject),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    CategoryMeta object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CategoryMetaBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'childs':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
          result.childs = valueDes;
          break;
        case r'parents':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
          result.parents = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CategoryMeta deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CategoryMetaBuilder();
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

