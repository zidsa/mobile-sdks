//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'address_type.g.dart';

class AddressType extends EnumClass {

  @BuiltValueEnumConst(wireName: r'home')
  static const AddressType home = _$home;
  @BuiltValueEnumConst(wireName: r'work')
  static const AddressType work = _$work;
  @BuiltValueEnumConst(wireName: r'friend')
  static const AddressType friend = _$friend;
  @BuiltValueEnumConst(wireName: r'general')
  static const AddressType general = _$general;

  static Serializer<AddressType> get serializer => _$addressTypeSerializer;

  const AddressType._(String name): super(name);

  static BuiltSet<AddressType> get values => _$values;
  static AddressType valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class AddressTypeMixin = Object with _$AddressTypeMixin;

