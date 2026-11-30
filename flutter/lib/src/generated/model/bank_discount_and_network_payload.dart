//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'bank_discount_and_network_payload.g.dart';

/// BankDiscountAndNetworkPayload
///
/// Properties:
/// * [cardBin] 
/// * [cardNetwork] 
@BuiltValue()
abstract class BankDiscountAndNetworkPayload implements Built<BankDiscountAndNetworkPayload, BankDiscountAndNetworkPayloadBuilder> {
  @BuiltValueField(wireName: r'card_bin')
  String get cardBin;

  @BuiltValueField(wireName: r'card_network')
  String get cardNetwork;

  BankDiscountAndNetworkPayload._();

  factory BankDiscountAndNetworkPayload([void updates(BankDiscountAndNetworkPayloadBuilder b)]) = _$BankDiscountAndNetworkPayload;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BankDiscountAndNetworkPayloadBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BankDiscountAndNetworkPayload> get serializer => _$BankDiscountAndNetworkPayloadSerializer();
}

class _$BankDiscountAndNetworkPayloadSerializer implements PrimitiveSerializer<BankDiscountAndNetworkPayload> {
  @override
  final Iterable<Type> types = const [BankDiscountAndNetworkPayload, _$BankDiscountAndNetworkPayload];

  @override
  final String wireName = r'BankDiscountAndNetworkPayload';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BankDiscountAndNetworkPayload object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'card_bin';
    yield serializers.serialize(
      object.cardBin,
      specifiedType: const FullType(String),
    );
    yield r'card_network';
    yield serializers.serialize(
      object.cardNetwork,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BankDiscountAndNetworkPayload object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BankDiscountAndNetworkPayloadBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'card_bin':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.cardBin = valueDes;
          break;
        case r'card_network':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.cardNetwork = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BankDiscountAndNetworkPayload deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BankDiscountAndNetworkPayloadBuilder();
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

