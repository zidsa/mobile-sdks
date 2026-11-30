//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/ucp_models_catalog_product.dart';
import 'package:zid_mobile_sdks/src/generated/model/response_metadata.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'get_product_response.g.dart';

/// GetProductResponse
///
/// Properties:
/// * [product] 
/// * [ucp] 
@BuiltValue()
abstract class GetProductResponse implements Built<GetProductResponse, GetProductResponseBuilder> {
  @BuiltValueField(wireName: r'product')
  UcpModelsCatalogProduct get product;

  @BuiltValueField(wireName: r'ucp')
  ResponseMetadata get ucp;

  GetProductResponse._();

  factory GetProductResponse([void updates(GetProductResponseBuilder b)]) = _$GetProductResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(GetProductResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<GetProductResponse> get serializer => _$GetProductResponseSerializer();
}

class _$GetProductResponseSerializer implements PrimitiveSerializer<GetProductResponse> {
  @override
  final Iterable<Type> types = const [GetProductResponse, _$GetProductResponse];

  @override
  final String wireName = r'GetProductResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    GetProductResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'product';
    yield serializers.serialize(
      object.product,
      specifiedType: const FullType(UcpModelsCatalogProduct),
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
    GetProductResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required GetProductResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'product':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(UcpModelsCatalogProduct),
          ) as UcpModelsCatalogProduct;
          result.product.replace(valueDes);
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
  GetProductResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GetProductResponseBuilder();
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

