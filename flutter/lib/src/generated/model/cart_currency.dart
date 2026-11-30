//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/currency.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'cart_currency.g.dart';

/// CartCurrency
///
/// Properties:
/// * [cartCurrency] 
/// * [cartStoreCurrency] 
@BuiltValue()
abstract class CartCurrency implements Built<CartCurrency, CartCurrencyBuilder> {
  @BuiltValueField(wireName: r'cart_currency')
  Currency? get cartCurrency;

  @BuiltValueField(wireName: r'cart_store_currency')
  Currency? get cartStoreCurrency;

  CartCurrency._();

  factory CartCurrency([void updates(CartCurrencyBuilder b)]) = _$CartCurrency;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CartCurrencyBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CartCurrency> get serializer => _$CartCurrencySerializer();
}

class _$CartCurrencySerializer implements PrimitiveSerializer<CartCurrency> {
  @override
  final Iterable<Type> types = const [CartCurrency, _$CartCurrency];

  @override
  final String wireName = r'CartCurrency';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CartCurrency object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.cartCurrency != null) {
      yield r'cart_currency';
      yield serializers.serialize(
        object.cartCurrency,
        specifiedType: const FullType(Currency),
      );
    }
    if (object.cartStoreCurrency != null) {
      yield r'cart_store_currency';
      yield serializers.serialize(
        object.cartStoreCurrency,
        specifiedType: const FullType(Currency),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    CartCurrency object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CartCurrencyBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'cart_currency':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Currency),
          ) as Currency;
          result.cartCurrency.replace(valueDes);
          break;
        case r'cart_store_currency':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Currency),
          ) as Currency;
          result.cartStoreCurrency.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CartCurrency deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CartCurrencyBuilder();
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

