//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'volume_discount_nudge.g.dart';

/// VolumeDiscountNudge
///
/// Properties:
/// * [extraSavingString] 
/// * [quantity] 
@BuiltValue()
abstract class VolumeDiscountNudge implements Built<VolumeDiscountNudge, VolumeDiscountNudgeBuilder> {
  @BuiltValueField(wireName: r'extra_saving_string')
  String get extraSavingString;

  @BuiltValueField(wireName: r'quantity')
  int get quantity;

  VolumeDiscountNudge._();

  factory VolumeDiscountNudge([void updates(VolumeDiscountNudgeBuilder b)]) = _$VolumeDiscountNudge;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(VolumeDiscountNudgeBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<VolumeDiscountNudge> get serializer => _$VolumeDiscountNudgeSerializer();
}

class _$VolumeDiscountNudgeSerializer implements PrimitiveSerializer<VolumeDiscountNudge> {
  @override
  final Iterable<Type> types = const [VolumeDiscountNudge, _$VolumeDiscountNudge];

  @override
  final String wireName = r'VolumeDiscountNudge';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    VolumeDiscountNudge object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'extra_saving_string';
    yield serializers.serialize(
      object.extraSavingString,
      specifiedType: const FullType(String),
    );
    yield r'quantity';
    yield serializers.serialize(
      object.quantity,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    VolumeDiscountNudge object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required VolumeDiscountNudgeBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'extra_saving_string':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.extraSavingString = valueDes;
          break;
        case r'quantity':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.quantity = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  VolumeDiscountNudge deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = VolumeDiscountNudgeBuilder();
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

