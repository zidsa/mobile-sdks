//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/return_request_status.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'order_return_request.g.dart';

/// The order's latest Return Request, as the invoice summarises it.
///
/// Properties:
/// * [createdAt] 
/// * [id] 
/// * [productsCount] 
/// * [status] 
@BuiltValue()
abstract class OrderReturnRequest implements Built<OrderReturnRequest, OrderReturnRequestBuilder> {
  @BuiltValueField(wireName: r'created_at')
  DateTime get createdAt;

  @BuiltValueField(wireName: r'id')
  int get id;

  @BuiltValueField(wireName: r'products_count')
  int get productsCount;

  @BuiltValueField(wireName: r'status')
  ReturnRequestStatus get status;

  OrderReturnRequest._();

  factory OrderReturnRequest([void updates(OrderReturnRequestBuilder b)]) = _$OrderReturnRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(OrderReturnRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<OrderReturnRequest> get serializer => _$OrderReturnRequestSerializer();
}

class _$OrderReturnRequestSerializer implements PrimitiveSerializer<OrderReturnRequest> {
  @override
  final Iterable<Type> types = const [OrderReturnRequest, _$OrderReturnRequest];

  @override
  final String wireName = r'OrderReturnRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    OrderReturnRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'created_at';
    yield serializers.serialize(
      object.createdAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(int),
    );
    yield r'products_count';
    yield serializers.serialize(
      object.productsCount,
      specifiedType: const FullType(int),
    );
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(ReturnRequestStatus),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    OrderReturnRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required OrderReturnRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'created_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.createdAt = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.id = valueDes;
          break;
        case r'products_count':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.productsCount = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ReturnRequestStatus),
          ) as ReturnRequestStatus;
          result.status.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  OrderReturnRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = OrderReturnRequestBuilder();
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

