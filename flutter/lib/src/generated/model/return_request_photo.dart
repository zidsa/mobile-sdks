//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'return_request_photo.g.dart';

/// ReturnRequestPhoto
///
/// Properties:
/// * [path] 
/// * [url] 
@BuiltValue()
abstract class ReturnRequestPhoto implements Built<ReturnRequestPhoto, ReturnRequestPhotoBuilder> {
  @BuiltValueField(wireName: r'path')
  String get path;

  @BuiltValueField(wireName: r'url')
  String get url;

  ReturnRequestPhoto._();

  factory ReturnRequestPhoto([void updates(ReturnRequestPhotoBuilder b)]) = _$ReturnRequestPhoto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ReturnRequestPhotoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ReturnRequestPhoto> get serializer => _$ReturnRequestPhotoSerializer();
}

class _$ReturnRequestPhotoSerializer implements PrimitiveSerializer<ReturnRequestPhoto> {
  @override
  final Iterable<Type> types = const [ReturnRequestPhoto, _$ReturnRequestPhoto];

  @override
  final String wireName = r'ReturnRequestPhoto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ReturnRequestPhoto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'path';
    yield serializers.serialize(
      object.path,
      specifiedType: const FullType(String),
    );
    yield r'url';
    yield serializers.serialize(
      object.url,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ReturnRequestPhoto object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ReturnRequestPhotoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'path':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.path = valueDes;
          break;
        case r'url':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.url = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ReturnRequestPhoto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ReturnRequestPhotoBuilder();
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

