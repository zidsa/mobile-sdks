// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sadad_bill_status.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const SadadBillStatus _$pending = const SadadBillStatus._('pending');
const SadadBillStatus _$paid = const SadadBillStatus._('paid');
const SadadBillStatus _$expired = const SadadBillStatus._('expired');
const SadadBillStatus _$cancelled = const SadadBillStatus._('cancelled');

SadadBillStatus _$valueOf(String name) {
  switch (name) {
    case 'pending':
      return _$pending;
    case 'paid':
      return _$paid;
    case 'expired':
      return _$expired;
    case 'cancelled':
      return _$cancelled;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<SadadBillStatus> _$values = BuiltSet<SadadBillStatus>(
  const <SadadBillStatus>[_$pending, _$paid, _$expired, _$cancelled],
);

class _$SadadBillStatusMeta {
  const _$SadadBillStatusMeta();
  SadadBillStatus get pending => _$pending;
  SadadBillStatus get paid => _$paid;
  SadadBillStatus get expired => _$expired;
  SadadBillStatus get cancelled => _$cancelled;
  SadadBillStatus valueOf(String name) => _$valueOf(name);
  BuiltSet<SadadBillStatus> get values => _$values;
}

mixin _$SadadBillStatusMixin {
  // ignore: non_constant_identifier_names
  _$SadadBillStatusMeta get SadadBillStatus => const _$SadadBillStatusMeta();
}

Serializer<SadadBillStatus> _$sadadBillStatusSerializer =
    _$SadadBillStatusSerializer();

class _$SadadBillStatusSerializer
    implements PrimitiveSerializer<SadadBillStatus> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'pending': 'pending',
    'paid': 'paid',
    'expired': 'expired',
    'cancelled': 'cancelled',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'pending': 'pending',
    'paid': 'paid',
    'expired': 'expired',
    'cancelled': 'cancelled',
  };

  @override
  final Iterable<Type> types = const <Type>[SadadBillStatus];
  @override
  final String wireName = 'SadadBillStatus';

  @override
  Object serialize(
    Serializers serializers,
    SadadBillStatus object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  SadadBillStatus deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => SadadBillStatus.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
