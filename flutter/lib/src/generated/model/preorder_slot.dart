//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'preorder_slot.g.dart';

/// PreorderSlot
///
/// Properties:
/// * [available] 
/// * [id] 
/// * [isUnlimited] 
@BuiltValue()
abstract class PreorderSlot implements Built<PreorderSlot, PreorderSlotBuilder> {
  @BuiltValueField(wireName: r'available')
  int? get available;

  @BuiltValueField(wireName: r'id')
  String? get id;

  @BuiltValueField(wireName: r'is_unlimited')
  bool? get isUnlimited;

  PreorderSlot._();

  factory PreorderSlot([void updates(PreorderSlotBuilder b)]) = _$PreorderSlot;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PreorderSlotBuilder b) => b
      ..isUnlimited = false;

  @BuiltValueSerializer(custom: true)
  static Serializer<PreorderSlot> get serializer => _$PreorderSlotSerializer();
}

class _$PreorderSlotSerializer implements PrimitiveSerializer<PreorderSlot> {
  @override
  final Iterable<Type> types = const [PreorderSlot, _$PreorderSlot];

  @override
  final String wireName = r'PreorderSlot';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PreorderSlot object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.available != null) {
      yield r'available';
      yield serializers.serialize(
        object.available,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.isUnlimited != null) {
      yield r'is_unlimited';
      yield serializers.serialize(
        object.isUnlimited,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    PreorderSlot object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PreorderSlotBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'available':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.available = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.id = valueDes;
          break;
        case r'is_unlimited':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isUnlimited = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PreorderSlot deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PreorderSlotBuilder();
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

