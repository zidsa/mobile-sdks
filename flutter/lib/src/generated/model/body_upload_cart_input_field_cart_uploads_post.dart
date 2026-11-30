//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'body_upload_cart_input_field_cart_uploads_post.g.dart';

/// BodyUploadCartInputFieldCartUploadsPost
///
/// Properties:
/// * [fileType] 
/// * [upload] 
@BuiltValue()
abstract class BodyUploadCartInputFieldCartUploadsPost implements Built<BodyUploadCartInputFieldCartUploadsPost, BodyUploadCartInputFieldCartUploadsPostBuilder> {
  @BuiltValueField(wireName: r'file_type')
  BodyUploadCartInputFieldCartUploadsPostFileTypeEnum? get fileType;
  // enum fileTypeEnum {  image,  file,  };

  @BuiltValueField(wireName: r'upload')
  String get upload;

  BodyUploadCartInputFieldCartUploadsPost._();

  factory BodyUploadCartInputFieldCartUploadsPost([void updates(BodyUploadCartInputFieldCartUploadsPostBuilder b)]) = _$BodyUploadCartInputFieldCartUploadsPost;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BodyUploadCartInputFieldCartUploadsPostBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BodyUploadCartInputFieldCartUploadsPost> get serializer => _$BodyUploadCartInputFieldCartUploadsPostSerializer();
}

class _$BodyUploadCartInputFieldCartUploadsPostSerializer implements PrimitiveSerializer<BodyUploadCartInputFieldCartUploadsPost> {
  @override
  final Iterable<Type> types = const [BodyUploadCartInputFieldCartUploadsPost, _$BodyUploadCartInputFieldCartUploadsPost];

  @override
  final String wireName = r'BodyUploadCartInputFieldCartUploadsPost';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BodyUploadCartInputFieldCartUploadsPost object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.fileType != null) {
      yield r'file_type';
      yield serializers.serialize(
        object.fileType,
        specifiedType: const FullType(BodyUploadCartInputFieldCartUploadsPostFileTypeEnum),
      );
    }
    yield r'upload';
    yield serializers.serialize(
      object.upload,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BodyUploadCartInputFieldCartUploadsPost object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BodyUploadCartInputFieldCartUploadsPostBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'file_type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BodyUploadCartInputFieldCartUploadsPostFileTypeEnum),
          ) as BodyUploadCartInputFieldCartUploadsPostFileTypeEnum;
          result.fileType = valueDes;
          break;
        case r'upload':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.upload = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BodyUploadCartInputFieldCartUploadsPost deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BodyUploadCartInputFieldCartUploadsPostBuilder();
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

class BodyUploadCartInputFieldCartUploadsPostFileTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'image')
  static const BodyUploadCartInputFieldCartUploadsPostFileTypeEnum image = _$bodyUploadCartInputFieldCartUploadsPostFileTypeEnum_image;
  @BuiltValueEnumConst(wireName: r'file')
  static const BodyUploadCartInputFieldCartUploadsPostFileTypeEnum file = _$bodyUploadCartInputFieldCartUploadsPostFileTypeEnum_file;

  static Serializer<BodyUploadCartInputFieldCartUploadsPostFileTypeEnum> get serializer => _$bodyUploadCartInputFieldCartUploadsPostFileTypeEnumSerializer;

  const BodyUploadCartInputFieldCartUploadsPostFileTypeEnum._(String name): super(name);

  static BuiltSet<BodyUploadCartInputFieldCartUploadsPostFileTypeEnum> get values => _$bodyUploadCartInputFieldCartUploadsPostFileTypeEnumValues;
  static BodyUploadCartInputFieldCartUploadsPostFileTypeEnum valueOf(String name) => _$bodyUploadCartInputFieldCartUploadsPostFileTypeEnumValueOf(name);
}

