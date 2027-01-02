//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/order.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'transaction_slip_response.g.dart';

/// TransactionSlipResponse
///
/// Properties:
/// * [order] 
@BuiltValue()
abstract class TransactionSlipResponse implements Built<TransactionSlipResponse, TransactionSlipResponseBuilder> {
  @BuiltValueField(wireName: r'order')
  Order get order;

  TransactionSlipResponse._();

  factory TransactionSlipResponse([void updates(TransactionSlipResponseBuilder b)]) = _$TransactionSlipResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TransactionSlipResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TransactionSlipResponse> get serializer => _$TransactionSlipResponseSerializer();
}

class _$TransactionSlipResponseSerializer implements PrimitiveSerializer<TransactionSlipResponse> {
  @override
  final Iterable<Type> types = const [TransactionSlipResponse, _$TransactionSlipResponse];

  @override
  final String wireName = r'TransactionSlipResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TransactionSlipResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'order';
    yield serializers.serialize(
      object.order,
      specifiedType: const FullType(Order),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    TransactionSlipResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TransactionSlipResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'order':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Order),
          ) as Order;
          result.order.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TransactionSlipResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TransactionSlipResponseBuilder();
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

