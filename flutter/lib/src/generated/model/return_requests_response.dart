//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/return_request_summary.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'return_requests_response.g.dart';

/// An order's Return Requests, newest first.
///
/// Properties:
/// * [returnRequests] 
@BuiltValue()
abstract class ReturnRequestsResponse implements Built<ReturnRequestsResponse, ReturnRequestsResponseBuilder> {
  @BuiltValueField(wireName: r'return_requests')
  BuiltList<ReturnRequestSummary> get returnRequests;

  ReturnRequestsResponse._();

  factory ReturnRequestsResponse([void updates(ReturnRequestsResponseBuilder b)]) = _$ReturnRequestsResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ReturnRequestsResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ReturnRequestsResponse> get serializer => _$ReturnRequestsResponseSerializer();
}

class _$ReturnRequestsResponseSerializer implements PrimitiveSerializer<ReturnRequestsResponse> {
  @override
  final Iterable<Type> types = const [ReturnRequestsResponse, _$ReturnRequestsResponse];

  @override
  final String wireName = r'ReturnRequestsResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ReturnRequestsResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'return_requests';
    yield serializers.serialize(
      object.returnRequests,
      specifiedType: const FullType(BuiltList, [FullType(ReturnRequestSummary)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ReturnRequestsResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ReturnRequestsResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'return_requests':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(ReturnRequestSummary)]),
          ) as BuiltList<ReturnRequestSummary>;
          result.returnRequests.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ReturnRequestsResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ReturnRequestsResponseBuilder();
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

