//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/ucp_models_catalog_product.dart';
import 'package:zid_mobile_sdks/src/generated/model/message.dart';
import 'package:built_collection/built_collection.dart';
import 'package:zid_mobile_sdks/src/generated/model/response_metadata.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'lookup_response.g.dart';

/// LookupResponse
///
/// Properties:
/// * [messages] 
/// * [products] 
/// * [ucp] 
@BuiltValue()
abstract class LookupResponse implements Built<LookupResponse, LookupResponseBuilder> {
  @BuiltValueField(wireName: r'messages')
  BuiltList<Message>? get messages;

  @BuiltValueField(wireName: r'products')
  BuiltList<UcpModelsCatalogProduct> get products;

  @BuiltValueField(wireName: r'ucp')
  ResponseMetadata get ucp;

  LookupResponse._();

  factory LookupResponse([void updates(LookupResponseBuilder b)]) = _$LookupResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(LookupResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<LookupResponse> get serializer => _$LookupResponseSerializer();
}

class _$LookupResponseSerializer implements PrimitiveSerializer<LookupResponse> {
  @override
  final Iterable<Type> types = const [LookupResponse, _$LookupResponse];

  @override
  final String wireName = r'LookupResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    LookupResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.messages != null) {
      yield r'messages';
      yield serializers.serialize(
        object.messages,
        specifiedType: const FullType.nullable(BuiltList, [FullType(Message)]),
      );
    }
    yield r'products';
    yield serializers.serialize(
      object.products,
      specifiedType: const FullType(BuiltList, [FullType(UcpModelsCatalogProduct)]),
    );
    yield r'ucp';
    yield serializers.serialize(
      object.ucp,
      specifiedType: const FullType(ResponseMetadata),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    LookupResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required LookupResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'messages':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(Message)]),
          ) as BuiltList<Message>?;
          if (valueDes == null) continue;
          result.messages.replace(valueDes);
          break;
        case r'products':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(UcpModelsCatalogProduct)]),
          ) as BuiltList<UcpModelsCatalogProduct>;
          result.products.replace(valueDes);
          break;
        case r'ucp':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ResponseMetadata),
          ) as ResponseMetadata;
          result.ucp.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  LookupResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = LookupResponseBuilder();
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

