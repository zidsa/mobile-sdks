//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'image_urls.g.dart';

/// ImageURLs
///
/// Properties:
/// * [fullSize] 
/// * [large] 
/// * [medium] 
/// * [small] 
/// * [thumbnail] 
@BuiltValue()
abstract class ImageURLs implements Built<ImageURLs, ImageURLsBuilder> {
  @BuiltValueField(wireName: r'full_size')
  String? get fullSize;

  @BuiltValueField(wireName: r'large')
  String? get large;

  @BuiltValueField(wireName: r'medium')
  String? get medium;

  @BuiltValueField(wireName: r'small')
  String? get small;

  @BuiltValueField(wireName: r'thumbnail')
  String? get thumbnail;

  ImageURLs._();

  factory ImageURLs([void updates(ImageURLsBuilder b)]) = _$ImageURLs;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ImageURLsBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ImageURLs> get serializer => _$ImageURLsSerializer();
}

class _$ImageURLsSerializer implements PrimitiveSerializer<ImageURLs> {
  @override
  final Iterable<Type> types = const [ImageURLs, _$ImageURLs];

  @override
  final String wireName = r'ImageURLs';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ImageURLs object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.fullSize != null) {
      yield r'full_size';
      yield serializers.serialize(
        object.fullSize,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.large != null) {
      yield r'large';
      yield serializers.serialize(
        object.large,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.medium != null) {
      yield r'medium';
      yield serializers.serialize(
        object.medium,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.small != null) {
      yield r'small';
      yield serializers.serialize(
        object.small,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.thumbnail != null) {
      yield r'thumbnail';
      yield serializers.serialize(
        object.thumbnail,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ImageURLs object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ImageURLsBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'full_size':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.fullSize = valueDes;
          break;
        case r'large':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.large = valueDes;
          break;
        case r'medium':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.medium = valueDes;
          break;
        case r'small':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.small = valueDes;
          break;
        case r'thumbnail':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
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
  ImageURLs deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ImageURLsBuilder();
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

