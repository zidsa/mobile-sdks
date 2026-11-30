//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:zid_mobile_sdks/src/generated/model/gifting_message_templates.dart';
import 'package:zid_mobile_sdks/src/generated/model/gifting_attachments.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'gifting_settings.g.dart';

/// GiftingSettings
///
/// Properties:
/// * [attachments] 
/// * [cardBuilder] 
/// * [isEnabled] 
/// * [isV2Enabled] 
/// * [messageTemplates] 
@BuiltValue()
abstract class GiftingSettings implements Built<GiftingSettings, GiftingSettingsBuilder> {
  @BuiltValueField(wireName: r'attachments')
  GiftingAttachments? get attachments;

  @BuiltValueField(wireName: r'card_builder')
  BuiltMap<String, JsonObject?>? get cardBuilder;

  @BuiltValueField(wireName: r'is_enabled')
  bool? get isEnabled;

  @BuiltValueField(wireName: r'is_v2_enabled')
  bool? get isV2Enabled;

  @BuiltValueField(wireName: r'message_templates')
  GiftingMessageTemplates? get messageTemplates;

  GiftingSettings._();

  factory GiftingSettings([void updates(GiftingSettingsBuilder b)]) = _$GiftingSettings;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(GiftingSettingsBuilder b) => b
      ..isEnabled = false
      ..isV2Enabled = false;

  @BuiltValueSerializer(custom: true)
  static Serializer<GiftingSettings> get serializer => _$GiftingSettingsSerializer();
}

class _$GiftingSettingsSerializer implements PrimitiveSerializer<GiftingSettings> {
  @override
  final Iterable<Type> types = const [GiftingSettings, _$GiftingSettings];

  @override
  final String wireName = r'GiftingSettings';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    GiftingSettings object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.attachments != null) {
      yield r'attachments';
      yield serializers.serialize(
        object.attachments,
        specifiedType: const FullType(GiftingAttachments),
      );
    }
    if (object.cardBuilder != null) {
      yield r'card_builder';
      yield serializers.serialize(
        object.cardBuilder,
        specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
      );
    }
    if (object.isEnabled != null) {
      yield r'is_enabled';
      yield serializers.serialize(
        object.isEnabled,
        specifiedType: const FullType(bool),
      );
    }
    if (object.isV2Enabled != null) {
      yield r'is_v2_enabled';
      yield serializers.serialize(
        object.isV2Enabled,
        specifiedType: const FullType(bool),
      );
    }
    if (object.messageTemplates != null) {
      yield r'message_templates';
      yield serializers.serialize(
        object.messageTemplates,
        specifiedType: const FullType(GiftingMessageTemplates),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    GiftingSettings object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required GiftingSettingsBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'attachments':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(GiftingAttachments),
          ) as GiftingAttachments;
          result.attachments.replace(valueDes);
          break;
        case r'card_builder':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>;
          result.cardBuilder.replace(valueDes);
          break;
        case r'is_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isEnabled = valueDes;
          break;
        case r'is_v2_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isV2Enabled = valueDes;
          break;
        case r'message_templates':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(GiftingMessageTemplates),
          ) as GiftingMessageTemplates;
          result.messageTemplates.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  GiftingSettings deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GiftingSettingsBuilder();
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

