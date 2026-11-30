//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/return_summary_product.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'return_summary_request.g.dart';

/// The form's full current selection; ``address_id`` only once one is chosen.
///
/// Properties:
/// * [addressId] 
/// * [products] 
@BuiltValue()
abstract class ReturnSummaryRequest implements Built<ReturnSummaryRequest, ReturnSummaryRequestBuilder> {
  @BuiltValueField(wireName: r'address_id')
  int? get addressId;

  @BuiltValueField(wireName: r'products')
  BuiltList<ReturnSummaryProduct> get products;

  ReturnSummaryRequest._();

  factory ReturnSummaryRequest([void updates(ReturnSummaryRequestBuilder b)]) = _$ReturnSummaryRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ReturnSummaryRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ReturnSummaryRequest> get serializer => _$ReturnSummaryRequestSerializer();
}

class _$ReturnSummaryRequestSerializer implements PrimitiveSerializer<ReturnSummaryRequest> {
  @override
  final Iterable<Type> types = const [ReturnSummaryRequest, _$ReturnSummaryRequest];

  @override
  final String wireName = r'ReturnSummaryRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ReturnSummaryRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.addressId != null) {
      yield r'address_id';
      yield serializers.serialize(
        object.addressId,
        specifiedType: const FullType.nullable(int),
      );
    }
    yield r'products';
    yield serializers.serialize(
      object.products,
      specifiedType: const FullType(BuiltList, [FullType(ReturnSummaryProduct)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ReturnSummaryRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ReturnSummaryRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'address_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.addressId = valueDes;
          break;
        case r'products':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(ReturnSummaryProduct)]),
          ) as BuiltList<ReturnSummaryProduct>;
          result.products.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ReturnSummaryRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ReturnSummaryRequestBuilder();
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

