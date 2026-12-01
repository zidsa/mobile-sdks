//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'custom_option_field_choice.g.dart';

/// CustomOptionFieldChoice
///
/// Properties:
/// * [formattedPrice] 
/// * [id] 
/// * [imageUrl] 
/// * [name] 
/// * [price] 
@BuiltValue()
abstract class CustomOptionFieldChoice implements Built<CustomOptionFieldChoice, CustomOptionFieldChoiceBuilder> {
  @BuiltValueField(wireName: r'formatted_price')
  String? get formattedPrice;

  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'image_url')
  String? get imageUrl;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'price')
  num? get price;

  CustomOptionFieldChoice._();

  factory CustomOptionFieldChoice([void updates(CustomOptionFieldChoiceBuilder b)]) = _$CustomOptionFieldChoice;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CustomOptionFieldChoiceBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CustomOptionFieldChoice> get serializer => _$CustomOptionFieldChoiceSerializer();
}

class _$CustomOptionFieldChoiceSerializer implements PrimitiveSerializer<CustomOptionFieldChoice> {
  @override
  final Iterable<Type> types = const [CustomOptionFieldChoice, _$CustomOptionFieldChoice];

  @override
  final String wireName = r'CustomOptionFieldChoice';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CustomOptionFieldChoice object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.formattedPrice != null) {
      yield r'formatted_price';
      yield serializers.serialize(
        object.formattedPrice,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    if (object.imageUrl != null) {
      yield r'image_url';
      yield serializers.serialize(
        object.imageUrl,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    if (object.price != null) {
      yield r'price';
      yield serializers.serialize(
        object.price,
        specifiedType: const FullType.nullable(num),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    CustomOptionFieldChoice object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CustomOptionFieldChoiceBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'formatted_price':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.formattedPrice = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'image_url':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.imageUrl = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'price':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.price = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CustomOptionFieldChoice deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CustomOptionFieldChoiceBuilder();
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

