//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'integrated_payment_option.g.dart';

class IntegratedPaymentOption extends EnumClass {

  @BuiltValueEnumConst(wireName: r'amex')
  static const IntegratedPaymentOption amex = _$amex;
  @BuiltValueEnumConst(wireName: r'apple_pay')
  static const IntegratedPaymentOption applePay = _$applePay;
  @BuiltValueEnumConst(wireName: r'apple_pay_mada')
  static const IntegratedPaymentOption applePayMada = _$applePayMada;
  @BuiltValueEnumConst(wireName: r'apple_pay_visa')
  static const IntegratedPaymentOption applePayVisa = _$applePayVisa;
  @BuiltValueEnumConst(wireName: r'samsung_pay')
  static const IntegratedPaymentOption samsungPay = _$samsungPay;
  @BuiltValueEnumConst(wireName: r'samsung_pay_visa')
  static const IntegratedPaymentOption samsungPayVisa = _$samsungPayVisa;
  @BuiltValueEnumConst(wireName: r'samsung_pay_mada')
  static const IntegratedPaymentOption samsungPayMada = _$samsungPayMada;
  @BuiltValueEnumConst(wireName: r'visa_mastercard')
  static const IntegratedPaymentOption visaMastercard = _$visaMastercard;
  @BuiltValueEnumConst(wireName: r'visa')
  static const IntegratedPaymentOption visa = _$visa;
  @BuiltValueEnumConst(wireName: r'mastercard')
  static const IntegratedPaymentOption mastercard = _$mastercard;
  @BuiltValueEnumConst(wireName: r'knet')
  static const IntegratedPaymentOption knet = _$knet;
  @BuiltValueEnumConst(wireName: r'mada')
  static const IntegratedPaymentOption mada = _$mada;
  @BuiltValueEnumConst(wireName: r'mispay_installments')
  static const IntegratedPaymentOption mispayInstallments = _$mispayInstallments;
  @BuiltValueEnumConst(wireName: r'omannet')
  static const IntegratedPaymentOption omannet = _$omannet;
  @BuiltValueEnumConst(wireName: r'stc_pay')
  static const IntegratedPaymentOption stcPay = _$stcPay;
  @BuiltValueEnumConst(wireName: r'paymob_redirection')
  static const IntegratedPaymentOption paymobRedirection = _$paymobRedirection;
  @BuiltValueEnumConst(wireName: r'tabby_installments')
  static const IntegratedPaymentOption tabbyInstallments = _$tabbyInstallments;
  @BuiltValueEnumConst(wireName: r'tabby_pay_later')
  static const IntegratedPaymentOption tabbyPayLater = _$tabbyPayLater;
  @BuiltValueEnumConst(wireName: r'tamara')
  static const IntegratedPaymentOption tamara = _$tamara;
  @BuiltValueEnumConst(wireName: r'tamara_installments')
  static const IntegratedPaymentOption tamaraInstallments = _$tamaraInstallments;
  @BuiltValueEnumConst(wireName: r'tamara_installments_6')
  static const IntegratedPaymentOption tamaraInstallments6 = _$tamaraInstallments6;
  @BuiltValueEnumConst(wireName: r'tamara_installments_4')
  static const IntegratedPaymentOption tamaraInstallments4 = _$tamaraInstallments4;
  @BuiltValueEnumConst(wireName: r'tamara_pay_later')
  static const IntegratedPaymentOption tamaraPayLater = _$tamaraPayLater;
  @BuiltValueEnumConst(wireName: r'emkan_installments')
  static const IntegratedPaymentOption emkanInstallments = _$emkanInstallments;
  @BuiltValueEnumConst(wireName: r'madfu_installments')
  static const IntegratedPaymentOption madfuInstallments = _$madfuInstallments;
  @BuiltValueEnumConst(wireName: r'fina_installments')
  static const IntegratedPaymentOption finaInstallments = _$finaInstallments;
  @BuiltValueEnumConst(wireName: r'sadad')
  static const IntegratedPaymentOption sadad = _$sadad;

  static Serializer<IntegratedPaymentOption> get serializer => _$integratedPaymentOptionSerializer;

  const IntegratedPaymentOption._(String name): super(name);

  static BuiltSet<IntegratedPaymentOption> get values => _$values;
  static IntegratedPaymentOption valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class IntegratedPaymentOptionMixin = Object with _$IntegratedPaymentOptionMixin;

