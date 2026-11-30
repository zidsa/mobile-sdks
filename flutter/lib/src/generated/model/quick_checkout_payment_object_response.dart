//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/payment_code.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'quick_checkout_payment_object_response.g.dart';

/// QuickCheckoutPaymentObjectResponse
///
/// Properties:
/// * [paymentCode] 
/// * [status] 
@BuiltValue()
abstract class QuickCheckoutPaymentObjectResponse implements Built<QuickCheckoutPaymentObjectResponse, QuickCheckoutPaymentObjectResponseBuilder> {
  @BuiltValueField(wireName: r'payment_code')
  PaymentCode get paymentCode;

  @BuiltValueField(wireName: r'status')
  String get status;

  QuickCheckoutPaymentObjectResponse._();

  factory QuickCheckoutPaymentObjectResponse([void updates(QuickCheckoutPaymentObjectResponseBuilder b)]) = _$QuickCheckoutPaymentObjectResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(QuickCheckoutPaymentObjectResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<QuickCheckoutPaymentObjectResponse> get serializer => _$QuickCheckoutPaymentObjectResponseSerializer();
}

class _$QuickCheckoutPaymentObjectResponseSerializer implements PrimitiveSerializer<QuickCheckoutPaymentObjectResponse> {
  @override
  final Iterable<Type> types = const [QuickCheckoutPaymentObjectResponse, _$QuickCheckoutPaymentObjectResponse];

  @override
  final String wireName = r'QuickCheckoutPaymentObjectResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    QuickCheckoutPaymentObjectResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'payment_code';
    yield serializers.serialize(
      object.paymentCode,
      specifiedType: const FullType(PaymentCode),
    );
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    QuickCheckoutPaymentObjectResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required QuickCheckoutPaymentObjectResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'payment_code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(PaymentCode),
          ) as PaymentCode;
          result.paymentCode.replace(valueDes);
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.status = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  QuickCheckoutPaymentObjectResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = QuickCheckoutPaymentObjectResponseBuilder();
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

