//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/return_request_status.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'return_request_summary.g.dart';

/// One Return Request in an order's history.  ``total`` is the requested value before Send Decisions and the accepted value afterwards.
///
/// Properties:
/// * [createdAt] 
/// * [id] 
/// * [orderId] 
/// * [productsCount] 
/// * [status] 
/// * [total] 
/// * [totalString] 
/// * [updatedAt] 
@BuiltValue()
abstract class ReturnRequestSummary implements Built<ReturnRequestSummary, ReturnRequestSummaryBuilder> {
  @BuiltValueField(wireName: r'created_at')
  DateTime get createdAt;

  @BuiltValueField(wireName: r'id')
  int get id;

  @BuiltValueField(wireName: r'order_id')
  int get orderId;

  @BuiltValueField(wireName: r'products_count')
  int get productsCount;

  @BuiltValueField(wireName: r'status')
  ReturnRequestStatus get status;

  @BuiltValueField(wireName: r'total')
  num get total;

  @BuiltValueField(wireName: r'total_string')
  String get totalString;

  @BuiltValueField(wireName: r'updated_at')
  DateTime get updatedAt;

  ReturnRequestSummary._();

  factory ReturnRequestSummary([void updates(ReturnRequestSummaryBuilder b)]) = _$ReturnRequestSummary;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ReturnRequestSummaryBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ReturnRequestSummary> get serializer => _$ReturnRequestSummarySerializer();
}

class _$ReturnRequestSummarySerializer implements PrimitiveSerializer<ReturnRequestSummary> {
  @override
  final Iterable<Type> types = const [ReturnRequestSummary, _$ReturnRequestSummary];

  @override
  final String wireName = r'ReturnRequestSummary';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ReturnRequestSummary object, {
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
    yield r'order_id';
    yield serializers.serialize(
      object.orderId,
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
    yield r'total';
    yield serializers.serialize(
      object.total,
      specifiedType: const FullType(num),
    );
    yield r'total_string';
    yield serializers.serialize(
      object.totalString,
      specifiedType: const FullType(String),
    );
    yield r'updated_at';
    yield serializers.serialize(
      object.updatedAt,
      specifiedType: const FullType(DateTime),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ReturnRequestSummary object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ReturnRequestSummaryBuilder result,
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
        case r'order_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.orderId = valueDes;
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
        case r'total':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.total = valueDes;
          break;
        case r'total_string':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.totalString = valueDes;
          break;
        case r'updated_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.updatedAt = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ReturnRequestSummary deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ReturnRequestSummaryBuilder();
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

