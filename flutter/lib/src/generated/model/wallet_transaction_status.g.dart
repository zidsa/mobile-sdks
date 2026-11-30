// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wallet_transaction_status.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const WalletTransactionStatus _$AUTHORIZED = const WalletTransactionStatus._(
  'AUTHORIZED',
);
const WalletTransactionStatus _$SUCCESS = const WalletTransactionStatus._(
  'SUCCESS',
);
const WalletTransactionStatus _$FAILED = const WalletTransactionStatus._(
  'FAILED',
);
const WalletTransactionStatus _$VOIDED = const WalletTransactionStatus._(
  'VOIDED',
);

WalletTransactionStatus _$valueOf(String name) {
  switch (name) {
    case 'AUTHORIZED':
      return _$AUTHORIZED;
    case 'SUCCESS':
      return _$SUCCESS;
    case 'FAILED':
      return _$FAILED;
    case 'VOIDED':
      return _$VOIDED;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<WalletTransactionStatus> _$values =
    BuiltSet<WalletTransactionStatus>(const <WalletTransactionStatus>[
      _$AUTHORIZED,
      _$SUCCESS,
      _$FAILED,
      _$VOIDED,
    ]);

class _$WalletTransactionStatusMeta {
  const _$WalletTransactionStatusMeta();
  WalletTransactionStatus get AUTHORIZED => _$AUTHORIZED;
  WalletTransactionStatus get SUCCESS => _$SUCCESS;
  WalletTransactionStatus get FAILED => _$FAILED;
  WalletTransactionStatus get VOIDED => _$VOIDED;
  WalletTransactionStatus valueOf(String name) => _$valueOf(name);
  BuiltSet<WalletTransactionStatus> get values => _$values;
}

mixin _$WalletTransactionStatusMixin {
  // ignore: non_constant_identifier_names
  _$WalletTransactionStatusMeta get WalletTransactionStatus =>
      const _$WalletTransactionStatusMeta();
}

Serializer<WalletTransactionStatus> _$walletTransactionStatusSerializer =
    _$WalletTransactionStatusSerializer();

class _$WalletTransactionStatusSerializer
    implements PrimitiveSerializer<WalletTransactionStatus> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'AUTHORIZED': 'AUTHORIZED',
    'SUCCESS': 'SUCCESS',
    'FAILED': 'FAILED',
    'VOIDED': 'VOIDED',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'AUTHORIZED': 'AUTHORIZED',
    'SUCCESS': 'SUCCESS',
    'FAILED': 'FAILED',
    'VOIDED': 'VOIDED',
  };

  @override
  final Iterable<Type> types = const <Type>[WalletTransactionStatus];
  @override
  final String wireName = 'WalletTransactionStatus';

  @override
  Object serialize(
    Serializers serializers,
    WalletTransactionStatus object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  WalletTransactionStatus deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => WalletTransactionStatus.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
