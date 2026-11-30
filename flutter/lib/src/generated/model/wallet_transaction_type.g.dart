// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wallet_transaction_type.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const WalletTransactionType _$DEBIT = const WalletTransactionType._('DEBIT');
const WalletTransactionType _$CREDIT = const WalletTransactionType._('CREDIT');

WalletTransactionType _$valueOf(String name) {
  switch (name) {
    case 'DEBIT':
      return _$DEBIT;
    case 'CREDIT':
      return _$CREDIT;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<WalletTransactionType> _$values =
    BuiltSet<WalletTransactionType>(const <WalletTransactionType>[
      _$DEBIT,
      _$CREDIT,
    ]);

class _$WalletTransactionTypeMeta {
  const _$WalletTransactionTypeMeta();
  WalletTransactionType get DEBIT => _$DEBIT;
  WalletTransactionType get CREDIT => _$CREDIT;
  WalletTransactionType valueOf(String name) => _$valueOf(name);
  BuiltSet<WalletTransactionType> get values => _$values;
}

mixin _$WalletTransactionTypeMixin {
  // ignore: non_constant_identifier_names
  _$WalletTransactionTypeMeta get WalletTransactionType =>
      const _$WalletTransactionTypeMeta();
}

Serializer<WalletTransactionType> _$walletTransactionTypeSerializer =
    _$WalletTransactionTypeSerializer();

class _$WalletTransactionTypeSerializer
    implements PrimitiveSerializer<WalletTransactionType> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'DEBIT': 'DEBIT',
    'CREDIT': 'CREDIT',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'DEBIT': 'DEBIT',
    'CREDIT': 'CREDIT',
  };

  @override
  final Iterable<Type> types = const <Type>[WalletTransactionType];
  @override
  final String wireName = 'WalletTransactionType';

  @override
  Object serialize(
    Serializers serializers,
    WalletTransactionType object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  WalletTransactionType deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => WalletTransactionType.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
