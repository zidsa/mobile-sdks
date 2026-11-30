//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'wallet_redeem_request.g.dart';

/// WalletRedeemRequest
///
/// Properties:
/// * [amount] 
@BuiltValue()
abstract class WalletRedeemRequest implements Built<WalletRedeemRequest, WalletRedeemRequestBuilder> {
  @BuiltValueField(wireName: r'amount')
  num get amount;

  WalletRedeemRequest._();

  factory WalletRedeemRequest([void updates(WalletRedeemRequestBuilder b)]) = _$WalletRedeemRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(WalletRedeemRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<WalletRedeemRequest> get serializer => _$WalletRedeemRequestSerializer();
}

class _$WalletRedeemRequestSerializer implements PrimitiveSerializer<WalletRedeemRequest> {
  @override
  final Iterable<Type> types = const [WalletRedeemRequest, _$WalletRedeemRequest];

  @override
  final String wireName = r'WalletRedeemRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    WalletRedeemRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'amount';
    yield serializers.serialize(
      object.amount,
      specifiedType: const FullType(num),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    WalletRedeemRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required WalletRedeemRequestBuilder result,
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
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  WalletRedeemRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = WalletRedeemRequestBuilder();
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

