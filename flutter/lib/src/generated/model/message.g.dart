// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const MessageSeverityEnum _$messageSeverityEnum_recoverable =
    const MessageSeverityEnum._('recoverable');
const MessageSeverityEnum _$messageSeverityEnum_unrecoverable =
    const MessageSeverityEnum._('unrecoverable');

MessageSeverityEnum _$messageSeverityEnumValueOf(String name) {
  switch (name) {
    case 'recoverable':
      return _$messageSeverityEnum_recoverable;
    case 'unrecoverable':
      return _$messageSeverityEnum_unrecoverable;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<MessageSeverityEnum> _$messageSeverityEnumValues =
    BuiltSet<MessageSeverityEnum>(const <MessageSeverityEnum>[
      _$messageSeverityEnum_recoverable,
      _$messageSeverityEnum_unrecoverable,
    ]);

const MessageTypeEnum _$messageTypeEnum_error = const MessageTypeEnum._(
  'error',
);
const MessageTypeEnum _$messageTypeEnum_info = const MessageTypeEnum._('info');

MessageTypeEnum _$messageTypeEnumValueOf(String name) {
  switch (name) {
    case 'error':
      return _$messageTypeEnum_error;
    case 'info':
      return _$messageTypeEnum_info;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<MessageTypeEnum> _$messageTypeEnumValues =
    BuiltSet<MessageTypeEnum>(const <MessageTypeEnum>[
      _$messageTypeEnum_error,
      _$messageTypeEnum_info,
    ]);

Serializer<MessageSeverityEnum> _$messageSeverityEnumSerializer =
    _$MessageSeverityEnumSerializer();
Serializer<MessageTypeEnum> _$messageTypeEnumSerializer =
    _$MessageTypeEnumSerializer();

class _$MessageSeverityEnumSerializer
    implements PrimitiveSerializer<MessageSeverityEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'recoverable': 'recoverable',
    'unrecoverable': 'unrecoverable',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'recoverable': 'recoverable',
    'unrecoverable': 'unrecoverable',
  };

  @override
  final Iterable<Type> types = const <Type>[MessageSeverityEnum];
  @override
  final String wireName = 'MessageSeverityEnum';

  @override
  Object serialize(
    Serializers serializers,
    MessageSeverityEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  MessageSeverityEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => MessageSeverityEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$MessageTypeEnumSerializer
    implements PrimitiveSerializer<MessageTypeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'error': 'error',
    'info': 'info',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'error': 'error',
    'info': 'info',
  };

  @override
  final Iterable<Type> types = const <Type>[MessageTypeEnum];
  @override
  final String wireName = 'MessageTypeEnum';

  @override
  Object serialize(
    Serializers serializers,
    MessageTypeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  MessageTypeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => MessageTypeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$Message extends Message {
  @override
  final String code;
  @override
  final String content;
  @override
  final MessageSeverityEnum? severity;
  @override
  final MessageTypeEnum type;

  factory _$Message([void Function(MessageBuilder)? updates]) =>
      (MessageBuilder()..update(updates))._build();

  _$Message._({
    required this.code,
    required this.content,
    this.severity,
    required this.type,
  }) : super._();
  @override
  Message rebuild(void Function(MessageBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  MessageBuilder toBuilder() => MessageBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Message &&
        code == other.code &&
        content == other.content &&
        severity == other.severity &&
        type == other.type;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, content.hashCode);
    _$hash = $jc(_$hash, severity.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Message')
          ..add('code', code)
          ..add('content', content)
          ..add('severity', severity)
          ..add('type', type))
        .toString();
  }
}

class MessageBuilder implements Builder<Message, MessageBuilder> {
  _$Message? _$v;

  String? _code;
  String? get code => _$this._code;
  set code(String? code) => _$this._code = code;

  String? _content;
  String? get content => _$this._content;
  set content(String? content) => _$this._content = content;

  MessageSeverityEnum? _severity;
  MessageSeverityEnum? get severity => _$this._severity;
  set severity(MessageSeverityEnum? severity) => _$this._severity = severity;

  MessageTypeEnum? _type;
  MessageTypeEnum? get type => _$this._type;
  set type(MessageTypeEnum? type) => _$this._type = type;

  MessageBuilder() {
    Message._defaults(this);
  }

  MessageBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _code = $v.code;
      _content = $v.content;
      _severity = $v.severity;
      _type = $v.type;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Message other) {
    _$v = other as _$Message;
  }

  @override
  void update(void Function(MessageBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Message build() => _build();

  _$Message _build() {
    final _$result =
        _$v ??
        _$Message._(
          code: BuiltValueNullFieldError.checkNotNull(code, r'Message', 'code'),
          content: BuiltValueNullFieldError.checkNotNull(
            content,
            r'Message',
            'content',
          ),
          severity: severity,
          type: BuiltValueNullFieldError.checkNotNull(type, r'Message', 'type'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
