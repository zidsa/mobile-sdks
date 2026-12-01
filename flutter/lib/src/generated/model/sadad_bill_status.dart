//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'sadad_bill_status.g.dart';

class SadadBillStatus extends EnumClass {

  @BuiltValueEnumConst(wireName: r'pending')
  static const SadadBillStatus pending = _$pending;
  @BuiltValueEnumConst(wireName: r'paid')
  static const SadadBillStatus paid = _$paid;
  @BuiltValueEnumConst(wireName: r'expired')
  static const SadadBillStatus expired = _$expired;
  @BuiltValueEnumConst(wireName: r'cancelled')
  static const SadadBillStatus cancelled = _$cancelled;

  static Serializer<SadadBillStatus> get serializer => _$sadadBillStatusSerializer;

  const SadadBillStatus._(String name): super(name);

  static BuiltSet<SadadBillStatus> get values => _$values;
  static SadadBillStatus valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class SadadBillStatusMixin = Object with _$SadadBillStatusMixin;

