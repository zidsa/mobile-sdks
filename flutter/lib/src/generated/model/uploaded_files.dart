//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'uploaded_files.g.dart';

/// UploadedFiles
///
/// Properties:
/// * [path] 
/// * [temporaryUrl] 
/// * [temporaryUrlExpiryDate] 
@BuiltValue()
abstract class UploadedFiles implements Built<UploadedFiles, UploadedFilesBuilder> {
  @BuiltValueField(wireName: r'path')
  String get path;

  @BuiltValueField(wireName: r'temporary_url')
  String get temporaryUrl;

  @BuiltValueField(wireName: r'temporary_url_expiry_date')
  DateTime get temporaryUrlExpiryDate;

  UploadedFiles._();

  factory UploadedFiles([void updates(UploadedFilesBuilder b)]) = _$UploadedFiles;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(UploadedFilesBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<UploadedFiles> get serializer => _$UploadedFilesSerializer();
}

class _$UploadedFilesSerializer implements PrimitiveSerializer<UploadedFiles> {
  @override
  final Iterable<Type> types = const [UploadedFiles, _$UploadedFiles];

  @override
  final String wireName = r'UploadedFiles';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    UploadedFiles object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'path';
    yield serializers.serialize(
      object.path,
      specifiedType: const FullType(String),
    );
    yield r'temporary_url';
    yield serializers.serialize(
      object.temporaryUrl,
      specifiedType: const FullType(String),
    );
    yield r'temporary_url_expiry_date';
    yield serializers.serialize(
      object.temporaryUrlExpiryDate,
      specifiedType: const FullType(DateTime),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    UploadedFiles object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required UploadedFilesBuilder result,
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
        case r'temporary_url':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.temporaryUrl = valueDes;
          break;
        case r'temporary_url_expiry_date':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.temporaryUrlExpiryDate = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  UploadedFiles deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = UploadedFilesBuilder();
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

