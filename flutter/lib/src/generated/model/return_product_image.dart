//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'return_product_image.g.dart';

/// The product's main image in each size, not the customer's photos.  Backend sends the platform placeholder for a product without an image.
///
/// Properties:
/// * [fullSize] 
/// * [large] 
/// * [medium] 
/// * [small] 
/// * [thumbnail] 
@BuiltValue()
abstract class ReturnProductImage implements Built<ReturnProductImage, ReturnProductImageBuilder> {
  @BuiltValueField(wireName: r'fullSize')
  String get fullSize;

  @BuiltValueField(wireName: r'large')
  String get large;

  @BuiltValueField(wireName: r'medium')
  String get medium;

  @BuiltValueField(wireName: r'small')
  String get small;

  @BuiltValueField(wireName: r'thumbnail')
  String get thumbnail;

  ReturnProductImage._();

  factory ReturnProductImage([void updates(ReturnProductImageBuilder b)]) = _$ReturnProductImage;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ReturnProductImageBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ReturnProductImage> get serializer => _$ReturnProductImageSerializer();
}

class _$ReturnProductImageSerializer implements PrimitiveSerializer<ReturnProductImage> {
  @override
  final Iterable<Type> types = const [ReturnProductImage, _$ReturnProductImage];

  @override
  final String wireName = r'ReturnProductImage';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ReturnProductImage object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'fullSize';
    yield serializers.serialize(
      object.fullSize,
      specifiedType: const FullType(String),
    );
    yield r'large';
    yield serializers.serialize(
      object.large,
      specifiedType: const FullType(String),
    );
    yield r'medium';
    yield serializers.serialize(
      object.medium,
      specifiedType: const FullType(String),
    );
    yield r'small';
    yield serializers.serialize(
      object.small,
      specifiedType: const FullType(String),
    );
    yield r'thumbnail';
    yield serializers.serialize(
      object.thumbnail,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ReturnProductImage object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ReturnProductImageBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'fullSize':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.fullSize = valueDes;
          break;
        case r'large':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.large = valueDes;
          break;
        case r'medium':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.medium = valueDes;
          break;
        case r'small':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.small = valueDes;
          break;
        case r'thumbnail':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.thumbnail = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ReturnProductImage deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ReturnProductImageBuilder();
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

