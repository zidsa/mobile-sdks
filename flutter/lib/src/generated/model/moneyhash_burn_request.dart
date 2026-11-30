//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'moneyhash_burn_request.g.dart';

/// MoneyhashBurnRequest
///
/// Properties:
/// * [amount] 
/// * [amountCurrency] 
/// * [loyaltyProgram] 
/// * [mobileWalletNumber] 
@BuiltValue()
abstract class MoneyhashBurnRequest implements Built<MoneyhashBurnRequest, MoneyhashBurnRequestBuilder> {
  @BuiltValueField(wireName: r'amount')
  num get amount;

  @BuiltValueField(wireName: r'amount_currency')
  String get amountCurrency;

  @BuiltValueField(wireName: r'loyalty_program')
  String get loyaltyProgram;

  @BuiltValueField(wireName: r'mobile_wallet_number')
  String get mobileWalletNumber;

  MoneyhashBurnRequest._();

  factory MoneyhashBurnRequest([void updates(MoneyhashBurnRequestBuilder b)]) = _$MoneyhashBurnRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(MoneyhashBurnRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<MoneyhashBurnRequest> get serializer => _$MoneyhashBurnRequestSerializer();
}

class _$MoneyhashBurnRequestSerializer implements PrimitiveSerializer<MoneyhashBurnRequest> {
  @override
  final Iterable<Type> types = const [MoneyhashBurnRequest, _$MoneyhashBurnRequest];

  @override
  final String wireName = r'MoneyhashBurnRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    MoneyhashBurnRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'amount';
    yield serializers.serialize(
      object.amount,
      specifiedType: const FullType(num),
    );
    yield r'amount_currency';
    yield serializers.serialize(
      object.amountCurrency,
      specifiedType: const FullType(String),
    );
    yield r'loyalty_program';
    yield serializers.serialize(
      object.loyaltyProgram,
      specifiedType: const FullType(String),
    );
    yield r'mobile_wallet_number';
    yield serializers.serialize(
      object.mobileWalletNumber,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    MoneyhashBurnRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required MoneyhashBurnRequestBuilder result,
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
        case r'amount_currency':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.amountCurrency = valueDes;
          break;
        case r'loyalty_program':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.loyaltyProgram = valueDes;
          break;
        case r'mobile_wallet_number':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.mobileWalletNumber = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  MoneyhashBurnRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = MoneyhashBurnRequestBuilder();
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

