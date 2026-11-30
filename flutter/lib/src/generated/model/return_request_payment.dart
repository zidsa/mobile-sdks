//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/return_request_payment_status.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'return_request_payment.g.dart';

/// The Payment Link for the Return Shipping Fee.  Backend confirmed the status codes on 2026-10-27. A ``failed`` payment is retried on the same ``payment_link_url``; ``cancelled`` means the request was cancelled.
///
/// Properties:
/// * [amount] 
/// * [amountString] 
/// * [createdAt] 
/// * [paidAmount] 
/// * [paidAmountString] 
/// * [paymentLinkUrl] 
/// * [status] 
@BuiltValue()
abstract class ReturnRequestPayment implements Built<ReturnRequestPayment, ReturnRequestPaymentBuilder> {
  @BuiltValueField(wireName: r'amount')
  num get amount;

  @BuiltValueField(wireName: r'amount_string')
  String get amountString;

  @BuiltValueField(wireName: r'created_at')
  DateTime get createdAt;

  @BuiltValueField(wireName: r'paid_amount')
  num get paidAmount;

  @BuiltValueField(wireName: r'paid_amount_string')
  String get paidAmountString;

  @BuiltValueField(wireName: r'payment_link_url')
  String? get paymentLinkUrl;

  @BuiltValueField(wireName: r'status')
  ReturnRequestPaymentStatus get status;

  ReturnRequestPayment._();

  factory ReturnRequestPayment([void updates(ReturnRequestPaymentBuilder b)]) = _$ReturnRequestPayment;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ReturnRequestPaymentBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ReturnRequestPayment> get serializer => _$ReturnRequestPaymentSerializer();
}

class _$ReturnRequestPaymentSerializer implements PrimitiveSerializer<ReturnRequestPayment> {
  @override
  final Iterable<Type> types = const [ReturnRequestPayment, _$ReturnRequestPayment];

  @override
  final String wireName = r'ReturnRequestPayment';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ReturnRequestPayment object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'amount';
    yield serializers.serialize(
      object.amount,
      specifiedType: const FullType(num),
    );
    yield r'amount_string';
    yield serializers.serialize(
      object.amountString,
      specifiedType: const FullType(String),
    );
    yield r'created_at';
    yield serializers.serialize(
      object.createdAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'paid_amount';
    yield serializers.serialize(
      object.paidAmount,
      specifiedType: const FullType(num),
    );
    yield r'paid_amount_string';
    yield serializers.serialize(
      object.paidAmountString,
      specifiedType: const FullType(String),
    );
    yield r'payment_link_url';
    yield object.paymentLinkUrl == null ? null : serializers.serialize(
      object.paymentLinkUrl,
      specifiedType: const FullType.nullable(String),
    );
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(ReturnRequestPaymentStatus),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ReturnRequestPayment object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ReturnRequestPaymentBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'amount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.amount = valueDes;
          break;
        case r'amount_string':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.amountString = valueDes;
          break;
        case r'created_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.createdAt = valueDes;
          break;
        case r'paid_amount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.paidAmount = valueDes;
          break;
        case r'paid_amount_string':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.paidAmountString = valueDes;
          break;
        case r'payment_link_url':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.paymentLinkUrl = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ReturnRequestPaymentStatus),
          ) as ReturnRequestPaymentStatus;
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
  ReturnRequestPayment deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ReturnRequestPaymentBuilder();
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

