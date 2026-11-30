//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'wallet_transaction_status.g.dart';

class WalletTransactionStatus extends EnumClass {

  @BuiltValueEnumConst(wireName: r'AUTHORIZED')
  static const WalletTransactionStatus AUTHORIZED = _$AUTHORIZED;
  @BuiltValueEnumConst(wireName: r'SUCCESS')
  static const WalletTransactionStatus SUCCESS = _$SUCCESS;
  @BuiltValueEnumConst(wireName: r'FAILED')
  static const WalletTransactionStatus FAILED = _$FAILED;
  @BuiltValueEnumConst(wireName: r'VOIDED')
  static const WalletTransactionStatus VOIDED = _$VOIDED;

  static Serializer<WalletTransactionStatus> get serializer => _$walletTransactionStatusSerializer;

  const WalletTransactionStatus._(String name): super(name);

  static BuiltSet<WalletTransactionStatus> get values => _$values;
  static WalletTransactionStatus valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class WalletTransactionStatusMixin = Object with _$WalletTransactionStatusMixin;

