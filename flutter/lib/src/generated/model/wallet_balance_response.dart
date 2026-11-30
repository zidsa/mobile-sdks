//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'wallet_balance_response.g.dart';

/// WalletBalanceResponse
///
/// Properties:
/// * [balance] 
/// * [currency] 
/// * [heldBalance] 
/// * [pendingCashback] 
/// * [totalBalance] 
@BuiltValue()
abstract class WalletBalanceResponse implements Built<WalletBalanceResponse, WalletBalanceResponseBuilder> {
  @BuiltValueField(wireName: r'balance')
  num get balance;

  @BuiltValueField(wireName: r'currency')
  String get currency;

  @BuiltValueField(wireName: r'held_balance')
  num get heldBalance;

  @BuiltValueField(wireName: r'pending_cashback')
  num get pendingCashback;

  @BuiltValueField(wireName: r'total_balance')
  num get totalBalance;

  WalletBalanceResponse._();

  factory WalletBalanceResponse([void updates(WalletBalanceResponseBuilder b)]) = _$WalletBalanceResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(WalletBalanceResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<WalletBalanceResponse> get serializer => _$WalletBalanceResponseSerializer();
}

class _$WalletBalanceResponseSerializer implements PrimitiveSerializer<WalletBalanceResponse> {
  @override
  final Iterable<Type> types = const [WalletBalanceResponse, _$WalletBalanceResponse];

  @override
  final String wireName = r'WalletBalanceResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    WalletBalanceResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'balance';
    yield serializers.serialize(
      object.balance,
      specifiedType: const FullType(num),
    );
    yield r'currency';
    yield serializers.serialize(
      object.currency,
      specifiedType: const FullType(String),
    );
    yield r'held_balance';
    yield serializers.serialize(
      object.heldBalance,
      specifiedType: const FullType(num),
    );
    yield r'pending_cashback';
    yield serializers.serialize(
      object.pendingCashback,
      specifiedType: const FullType(num),
    );
    yield r'total_balance';
    yield serializers.serialize(
      object.totalBalance,
      specifiedType: const FullType(num),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    WalletBalanceResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required WalletBalanceResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'balance':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.balance = valueDes;
          break;
        case r'currency':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.currency = valueDes;
          break;
        case r'held_balance':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.heldBalance = valueDes;
          break;
        case r'pending_cashback':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.pendingCashback = valueDes;
          break;
        case r'total_balance':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.totalBalance = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  WalletBalanceResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = WalletBalanceResponseBuilder();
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

