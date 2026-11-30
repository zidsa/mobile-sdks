//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'return_shipping_fee.g.dart';

/// The Return Shipping Fee the customer would owe, in the order currency.
///
/// Properties:
/// * [amount] 
/// * [amountString] 
@BuiltValue()
abstract class ReturnShippingFee implements Built<ReturnShippingFee, ReturnShippingFeeBuilder> {
  @BuiltValueField(wireName: r'amount')
  num get amount;

  @BuiltValueField(wireName: r'amount_string')
  String get amountString;

  ReturnShippingFee._();

  factory ReturnShippingFee([void updates(ReturnShippingFeeBuilder b)]) = _$ReturnShippingFee;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ReturnShippingFeeBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ReturnShippingFee> get serializer => _$ReturnShippingFeeSerializer();
}

class _$ReturnShippingFeeSerializer implements PrimitiveSerializer<ReturnShippingFee> {
  @override
  final Iterable<Type> types = const [ReturnShippingFee, _$ReturnShippingFee];

  @override
  final String wireName = r'ReturnShippingFee';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ReturnShippingFee object, {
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
  }

  @override
  Object serialize(
    Serializers serializers,
    ReturnShippingFee object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ReturnShippingFeeBuilder result,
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
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ReturnShippingFee deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ReturnShippingFeeBuilder();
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

