//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'gifting_product_category.g.dart';

/// GiftingProductCategory
///
/// Properties:
/// * [id] 
/// * [name] 
@BuiltValue()
abstract class GiftingProductCategory implements Built<GiftingProductCategory, GiftingProductCategoryBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'name')
  JsonObject? get name;

  GiftingProductCategory._();

  factory GiftingProductCategory([void updates(GiftingProductCategoryBuilder b)]) = _$GiftingProductCategory;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(GiftingProductCategoryBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<GiftingProductCategory> get serializer => _$GiftingProductCategorySerializer();
}

class _$GiftingProductCategorySerializer implements PrimitiveSerializer<GiftingProductCategory> {
  @override
  final Iterable<Type> types = const [GiftingProductCategory, _$GiftingProductCategory];

  @override
  final String wireName = r'GiftingProductCategory';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    GiftingProductCategory object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType.nullable(JsonObject),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    GiftingProductCategory object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required GiftingProductCategoryBuilder result,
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
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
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
  GiftingProductCategory deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GiftingProductCategoryBuilder();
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

