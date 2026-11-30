//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'wallet_transaction_type.g.dart';

class WalletTransactionType extends EnumClass {

  @BuiltValueEnumConst(wireName: r'DEBIT')
  static const WalletTransactionType DEBIT = _$DEBIT;
  @BuiltValueEnumConst(wireName: r'CREDIT')
  static const WalletTransactionType CREDIT = _$CREDIT;

  static Serializer<WalletTransactionType> get serializer => _$walletTransactionTypeSerializer;

  const WalletTransactionType._(String name): super(name);

  static BuiltSet<WalletTransactionType> get values => _$values;
  static WalletTransactionType valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class WalletTransactionTypeMixin = Object with _$WalletTransactionTypeMixin;

