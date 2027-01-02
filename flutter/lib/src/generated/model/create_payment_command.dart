//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'create_payment_command.g.dart';

/// CreatePaymentCommand
///
/// Properties:
/// * [amount] 
/// * [amountAfterCoupon] 
/// * [cartCurrencyIso] 
/// * [countryCode] 
/// * [couponCode] 
/// * [displayCurrencyIso] 
/// * [isBuyable] 
/// * [merchantReferenceId] 
/// * [paymentMethod] 
/// * [requiresShipping] 
/// * [sessionId] 
/// * [totals] 
/// * [zidpayPaymentMethodId] 
@BuiltValue()
abstract class CreatePaymentCommand implements Built<CreatePaymentCommand, CreatePaymentCommandBuilder> {
  @BuiltValueField(wireName: r'Amount')
  String? get amount;

  @BuiltValueField(wireName: r'AmountAfterCoupon')
  String? get amountAfterCoupon;

  @BuiltValueField(wireName: r'CartCurrencyIso')
  String? get cartCurrencyIso;

  @BuiltValueField(wireName: r'CountryCode')
  String? get countryCode;

  @BuiltValueField(wireName: r'CouponCode')
  String? get couponCode;

  @BuiltValueField(wireName: r'DisplayCurrencyIso')
  String? get displayCurrencyIso;

  @BuiltValueField(wireName: r'IsBuyable')
  bool? get isBuyable;

  @BuiltValueField(wireName: r'MerchantReferenceId')
  String? get merchantReferenceId;

  @BuiltValueField(wireName: r'PaymentMethod')
  int? get paymentMethod;

  @BuiltValueField(wireName: r'RequiresShipping')
  bool? get requiresShipping;

  @BuiltValueField(wireName: r'SessionId')
  String? get sessionId;

  @BuiltValueField(wireName: r'Totals')
  BuiltList<JsonObject?>? get totals;

  @BuiltValueField(wireName: r'ZidpayPaymentMethodId')
  int? get zidpayPaymentMethodId;

  CreatePaymentCommand._();

  factory CreatePaymentCommand([void updates(CreatePaymentCommandBuilder b)]) = _$CreatePaymentCommand;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CreatePaymentCommandBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CreatePaymentCommand> get serializer => _$CreatePaymentCommandSerializer();
}

class _$CreatePaymentCommandSerializer implements PrimitiveSerializer<CreatePaymentCommand> {
  @override
  final Iterable<Type> types = const [CreatePaymentCommand, _$CreatePaymentCommand];

  @override
  final String wireName = r'CreatePaymentCommand';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CreatePaymentCommand object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.amount != null) {
      yield r'Amount';
      yield serializers.serialize(
        object.amount,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.amountAfterCoupon != null) {
      yield r'AmountAfterCoupon';
      yield serializers.serialize(
        object.amountAfterCoupon,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.cartCurrencyIso != null) {
      yield r'CartCurrencyIso';
      yield serializers.serialize(
        object.cartCurrencyIso,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.countryCode != null) {
      yield r'CountryCode';
      yield serializers.serialize(
        object.countryCode,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.couponCode != null) {
      yield r'CouponCode';
      yield serializers.serialize(
        object.couponCode,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.displayCurrencyIso != null) {
      yield r'DisplayCurrencyIso';
      yield serializers.serialize(
        object.displayCurrencyIso,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.isBuyable != null) {
      yield r'IsBuyable';
      yield serializers.serialize(
        object.isBuyable,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.merchantReferenceId != null) {
      yield r'MerchantReferenceId';
      yield serializers.serialize(
        object.merchantReferenceId,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.paymentMethod != null) {
      yield r'PaymentMethod';
      yield serializers.serialize(
        object.paymentMethod,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.requiresShipping != null) {
      yield r'RequiresShipping';
      yield serializers.serialize(
        object.requiresShipping,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.sessionId != null) {
      yield r'SessionId';
      yield serializers.serialize(
        object.sessionId,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.totals != null) {
      yield r'Totals';
      yield serializers.serialize(
        object.totals,
        specifiedType: const FullType.nullable(BuiltList, [FullType.nullable(JsonObject)]),
      );
    }
    if (object.zidpayPaymentMethodId != null) {
      yield r'ZidpayPaymentMethodId';
      yield serializers.serialize(
        object.zidpayPaymentMethodId,
        specifiedType: const FullType.nullable(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    CreatePaymentCommand object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CreatePaymentCommandBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'Amount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.amount = valueDes;
          break;
        case r'AmountAfterCoupon':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.amountAfterCoupon = valueDes;
          break;
        case r'CartCurrencyIso':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.cartCurrencyIso = valueDes;
          break;
        case r'CountryCode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.countryCode = valueDes;
          break;
        case r'CouponCode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.couponCode = valueDes;
          break;
        case r'DisplayCurrencyIso':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.displayCurrencyIso = valueDes;
          break;
        case r'IsBuyable':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isBuyable = valueDes;
          break;
        case r'MerchantReferenceId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.merchantReferenceId = valueDes;
          break;
        case r'PaymentMethod':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.paymentMethod = valueDes;
          break;
        case r'RequiresShipping':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.requiresShipping = valueDes;
          break;
        case r'SessionId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.sessionId = valueDes;
          break;
        case r'Totals':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType.nullable(JsonObject)]),
          ) as BuiltList<JsonObject?>?;
          if (valueDes == null) continue;
          result.totals.replace(valueDes);
          break;
        case r'ZidpayPaymentMethodId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.zidpayPaymentMethodId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CreatePaymentCommand deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CreatePaymentCommandBuilder();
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

