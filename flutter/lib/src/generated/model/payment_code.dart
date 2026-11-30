//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/create_payment_command.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'payment_code.g.dart';

/// PaymentCode
///
/// Properties:
/// * [createPaymentCommand] 
@BuiltValue()
abstract class PaymentCode implements Built<PaymentCode, PaymentCodeBuilder> {
  @BuiltValueField(wireName: r'createPaymentCommand')
  CreatePaymentCommand get createPaymentCommand;

  PaymentCode._();

  factory PaymentCode([void updates(PaymentCodeBuilder b)]) = _$PaymentCode;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PaymentCodeBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PaymentCode> get serializer => _$PaymentCodeSerializer();
}

class _$PaymentCodeSerializer implements PrimitiveSerializer<PaymentCode> {
  @override
  final Iterable<Type> types = const [PaymentCode, _$PaymentCode];

  @override
  final String wireName = r'PaymentCode';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PaymentCode object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'createPaymentCommand';
    yield serializers.serialize(
      object.createPaymentCommand,
      specifiedType: const FullType(CreatePaymentCommand),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    PaymentCode object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PaymentCodeBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'createPaymentCommand':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(CreatePaymentCommand),
          ) as CreatePaymentCommand;
          result.createPaymentCommand.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PaymentCode deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PaymentCodeBuilder();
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

