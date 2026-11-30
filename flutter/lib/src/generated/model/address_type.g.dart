// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'address_type.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const AddressType _$home = const AddressType._('home');
const AddressType _$work = const AddressType._('work');
const AddressType _$friend = const AddressType._('friend');
const AddressType _$general = const AddressType._('general');

AddressType _$valueOf(String name) {
  switch (name) {
    case 'home':
      return _$home;
    case 'work':
      return _$work;
    case 'friend':
      return _$friend;
    case 'general':
      return _$general;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<AddressType> _$values = BuiltSet<AddressType>(
  const <AddressType>[_$home, _$work, _$friend, _$general],
);

class _$AddressTypeMeta {
  const _$AddressTypeMeta();
  AddressType get home => _$home;
  AddressType get work => _$work;
  AddressType get friend => _$friend;
  AddressType get general => _$general;
  AddressType valueOf(String name) => _$valueOf(name);
  BuiltSet<AddressType> get values => _$values;
}

mixin _$AddressTypeMixin {
  // ignore: non_constant_identifier_names
  _$AddressTypeMeta get AddressType => const _$AddressTypeMeta();
}

Serializer<AddressType> _$addressTypeSerializer = _$AddressTypeSerializer();

class _$AddressTypeSerializer implements PrimitiveSerializer<AddressType> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'home': 'home',
    'work': 'work',
    'friend': 'friend',
    'general': 'general',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'home': 'home',
    'work': 'work',
    'friend': 'friend',
    'general': 'general',
  };

  @override
  final Iterable<Type> types = const <Type>[AddressType];
  @override
  final String wireName = 'AddressType';

  @override
  Object serialize(
    Serializers serializers,
    AddressType object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  AddressType deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => AddressType.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
