//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'gifting_attachments.g.dart';

/// GiftingAttachments
///
/// Properties:
/// * [isEnabled] 
@BuiltValue()
abstract class GiftingAttachments implements Built<GiftingAttachments, GiftingAttachmentsBuilder> {
  @BuiltValueField(wireName: r'is_enabled')
  bool? get isEnabled;

  GiftingAttachments._();

  factory GiftingAttachments([void updates(GiftingAttachmentsBuilder b)]) = _$GiftingAttachments;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(GiftingAttachmentsBuilder b) => b
      ..isEnabled = false;

  @BuiltValueSerializer(custom: true)
  static Serializer<GiftingAttachments> get serializer => _$GiftingAttachmentsSerializer();
}

class _$GiftingAttachmentsSerializer implements PrimitiveSerializer<GiftingAttachments> {
  @override
  final Iterable<Type> types = const [GiftingAttachments, _$GiftingAttachments];

  @override
  final String wireName = r'GiftingAttachments';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    GiftingAttachments object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.isEnabled != null) {
      yield r'is_enabled';
      yield serializers.serialize(
        object.isEnabled,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    GiftingAttachments object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required GiftingAttachmentsBuilder result,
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
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  GiftingAttachments deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GiftingAttachmentsBuilder();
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

