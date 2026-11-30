//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/return_shipping_fee.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'return_summary.g.dart';

/// Backend's Order Summary for the form's current selection; nothing is saved.  ``total`` is the value of the selected products. ``fee`` is the Return Shipping Fee for the chosen Pickup Address, null when the store charges none. It is paid separately and never deducted from ``total``.
///
/// Properties:
/// * [fee] 
/// * [total] 
/// * [totalString] 
@BuiltValue()
abstract class ReturnSummary implements Built<ReturnSummary, ReturnSummaryBuilder> {
  @BuiltValueField(wireName: r'fee')
  ReturnShippingFee? get fee;

  @BuiltValueField(wireName: r'total')
  num get total;

  @BuiltValueField(wireName: r'total_string')
  String get totalString;

  ReturnSummary._();

  factory ReturnSummary([void updates(ReturnSummaryBuilder b)]) = _$ReturnSummary;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ReturnSummaryBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ReturnSummary> get serializer => _$ReturnSummarySerializer();
}

class _$ReturnSummarySerializer implements PrimitiveSerializer<ReturnSummary> {
  @override
  final Iterable<Type> types = const [ReturnSummary, _$ReturnSummary];

  @override
  final String wireName = r'ReturnSummary';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ReturnSummary object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.fee != null) {
      yield r'fee';
      yield serializers.serialize(
        object.fee,
        specifiedType: const FullType(ReturnShippingFee),
      );
    }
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
  }

  @override
  Object serialize(
    Serializers serializers,
    ReturnSummary object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ReturnSummaryBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'fee':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ReturnShippingFee),
          ) as ReturnShippingFee;
          result.fee.replace(valueDes);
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
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ReturnSummary deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ReturnSummaryBuilder();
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

