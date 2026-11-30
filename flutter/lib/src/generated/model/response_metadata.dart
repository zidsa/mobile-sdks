//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:zid_mobile_sdks/src/generated/model/capability_version.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'response_metadata.g.dart';

/// ResponseMetadata
///
/// Properties:
/// * [capabilities] 
/// * [status] 
/// * [version] 
@BuiltValue()
abstract class ResponseMetadata implements Built<ResponseMetadata, ResponseMetadataBuilder> {
  @BuiltValueField(wireName: r'capabilities')
  BuiltMap<String, BuiltList<CapabilityVersion>>? get capabilities;

  @BuiltValueField(wireName: r'status')
  ResponseMetadataStatusEnum? get status;
  // enum statusEnum {  success,  error,  };

  @BuiltValueField(wireName: r'version')
  String? get version;

  ResponseMetadata._();

  factory ResponseMetadata([void updates(ResponseMetadataBuilder b)]) = _$ResponseMetadata;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ResponseMetadataBuilder b) => b
      ..status = ResponseMetadataStatusEnum.valueOf('success')
      ..version = '2026-08-25';

  @BuiltValueSerializer(custom: true)
  static Serializer<ResponseMetadata> get serializer => _$ResponseMetadataSerializer();
}

class _$ResponseMetadataSerializer implements PrimitiveSerializer<ResponseMetadata> {
  @override
  final Iterable<Type> types = const [ResponseMetadata, _$ResponseMetadata];

  @override
  final String wireName = r'ResponseMetadata';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ResponseMetadata object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.capabilities != null) {
      yield r'capabilities';
      yield serializers.serialize(
        object.capabilities,
        specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType(BuiltList, [FullType(CapabilityVersion)])]),
      );
    }
    if (object.status != null) {
      yield r'status';
      yield serializers.serialize(
        object.status,
        specifiedType: const FullType(ResponseMetadataStatusEnum),
      );
    }
    if (object.version != null) {
      yield r'version';
      yield serializers.serialize(
        object.version,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ResponseMetadata object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ResponseMetadataBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'capabilities':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType(BuiltList, [FullType(CapabilityVersion)])]),
          ) as BuiltMap<String, BuiltList<CapabilityVersion>>?;
          if (valueDes == null) continue;
          result.capabilities.replace(valueDes);
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ResponseMetadataStatusEnum),
          ) as ResponseMetadataStatusEnum;
          result.status = valueDes;
          break;
        case r'version':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.version = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ResponseMetadata deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ResponseMetadataBuilder();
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

class ResponseMetadataStatusEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'success')
  static const ResponseMetadataStatusEnum success = _$responseMetadataStatusEnum_success;
  @BuiltValueEnumConst(wireName: r'error')
  static const ResponseMetadataStatusEnum error = _$responseMetadataStatusEnum_error;

  static Serializer<ResponseMetadataStatusEnum> get serializer => _$responseMetadataStatusEnumSerializer;

  const ResponseMetadataStatusEnum._(String name): super(name);

  static BuiltSet<ResponseMetadataStatusEnum> get values => _$responseMetadataStatusEnumValues;
  static ResponseMetadataStatusEnum valueOf(String name) => _$responseMetadataStatusEnumValueOf(name);
}

