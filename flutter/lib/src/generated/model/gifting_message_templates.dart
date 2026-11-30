//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'gifting_message_templates.g.dart';

/// GiftingMessageTemplates
///
/// Properties:
/// * [isEnabled] 
/// * [items] 
@BuiltValue()
abstract class GiftingMessageTemplates implements Built<GiftingMessageTemplates, GiftingMessageTemplatesBuilder> {
  @BuiltValueField(wireName: r'is_enabled')
  bool? get isEnabled;

  @BuiltValueField(wireName: r'items')
  BuiltList<String>? get items;

  GiftingMessageTemplates._();

  factory GiftingMessageTemplates([void updates(GiftingMessageTemplatesBuilder b)]) = _$GiftingMessageTemplates;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(GiftingMessageTemplatesBuilder b) => b
      ..isEnabled = false;

  @BuiltValueSerializer(custom: true)
  static Serializer<GiftingMessageTemplates> get serializer => _$GiftingMessageTemplatesSerializer();
}

class _$GiftingMessageTemplatesSerializer implements PrimitiveSerializer<GiftingMessageTemplates> {
  @override
  final Iterable<Type> types = const [GiftingMessageTemplates, _$GiftingMessageTemplates];

  @override
  final String wireName = r'GiftingMessageTemplates';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    GiftingMessageTemplates object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.isEnabled != null) {
      yield r'is_enabled';
      yield serializers.serialize(
        object.isEnabled,
        specifiedType: const FullType(bool),
      );
    }
    if (object.items != null) {
      yield r'items';
      yield serializers.serialize(
        object.items,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    GiftingMessageTemplates object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required GiftingMessageTemplatesBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'is_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isEnabled = valueDes;
          break;
        case r'items':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.items.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  GiftingMessageTemplates deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GiftingMessageTemplatesBuilder();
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

