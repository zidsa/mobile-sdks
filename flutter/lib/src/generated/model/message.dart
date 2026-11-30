//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'message.g.dart';

/// Message
///
/// Properties:
/// * [code] 
/// * [content] 
/// * [severity] 
/// * [type] 
@BuiltValue()
abstract class Message implements Built<Message, MessageBuilder> {
  @BuiltValueField(wireName: r'code')
  String get code;

  @BuiltValueField(wireName: r'content')
  String get content;

  @BuiltValueField(wireName: r'severity')
  MessageSeverityEnum? get severity;
  // enum severityEnum {  recoverable,  unrecoverable,  };

  @BuiltValueField(wireName: r'type')
  MessageTypeEnum get type;
  // enum typeEnum {  error,  info,  };

  Message._();

  factory Message([void updates(MessageBuilder b)]) = _$Message;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(MessageBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<Message> get serializer => _$MessageSerializer();
}

class _$MessageSerializer implements PrimitiveSerializer<Message> {
  @override
  final Iterable<Type> types = const [Message, _$Message];

  @override
  final String wireName = r'Message';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    Message object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'code';
    yield serializers.serialize(
      object.code,
      specifiedType: const FullType(String),
    );
    yield r'content';
    yield serializers.serialize(
      object.content,
      specifiedType: const FullType(String),
    );
    if (object.severity != null) {
      yield r'severity';
      yield serializers.serialize(
        object.severity,
        specifiedType: const FullType.nullable(MessageSeverityEnum),
      );
    }
    yield r'type';
    yield serializers.serialize(
      object.type,
      specifiedType: const FullType(MessageTypeEnum),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    Message object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required MessageBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.code = valueDes;
          break;
        case r'content':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.content = valueDes;
          break;
        case r'severity':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(MessageSeverityEnum),
          ) as MessageSeverityEnum?;
          if (valueDes == null) continue;
          result.severity = valueDes;
          break;
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(MessageTypeEnum),
          ) as MessageTypeEnum;
          result.type = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  Message deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = MessageBuilder();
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

class MessageSeverityEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'recoverable')
  static const MessageSeverityEnum recoverable = _$messageSeverityEnum_recoverable;
  @BuiltValueEnumConst(wireName: r'unrecoverable')
  static const MessageSeverityEnum unrecoverable = _$messageSeverityEnum_unrecoverable;

  static Serializer<MessageSeverityEnum> get serializer => _$messageSeverityEnumSerializer;

  const MessageSeverityEnum._(String name): super(name);

  static BuiltSet<MessageSeverityEnum> get values => _$messageSeverityEnumValues;
  static MessageSeverityEnum valueOf(String name) => _$messageSeverityEnumValueOf(name);
}

class MessageTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'error')
  static const MessageTypeEnum error = _$messageTypeEnum_error;
  @BuiltValueEnumConst(wireName: r'info')
  static const MessageTypeEnum info = _$messageTypeEnum_info;

  static Serializer<MessageTypeEnum> get serializer => _$messageTypeEnumSerializer;

  const MessageTypeEnum._(String name): super(name);

  static BuiltSet<MessageTypeEnum> get values => _$messageTypeEnumValues;
  static MessageTypeEnum valueOf(String name) => _$messageTypeEnumValueOf(name);
}

