// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gifting_settings.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$GiftingSettings extends GiftingSettings {
  @override
  final GiftingAttachments? attachments;
  @override
  final BuiltMap<String, JsonObject?>? cardBuilder;
  @override
  final bool? isEnabled;
  @override
  final bool? isV2Enabled;
  @override
  final GiftingMessageTemplates? messageTemplates;

  factory _$GiftingSettings([void Function(GiftingSettingsBuilder)? updates]) =>
      (GiftingSettingsBuilder()..update(updates))._build();

  _$GiftingSettings._({
    this.attachments,
    this.cardBuilder,
    this.isEnabled,
    this.isV2Enabled,
    this.messageTemplates,
  }) : super._();
  @override
  GiftingSettings rebuild(void Function(GiftingSettingsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GiftingSettingsBuilder toBuilder() => GiftingSettingsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GiftingSettings &&
        attachments == other.attachments &&
        cardBuilder == other.cardBuilder &&
        isEnabled == other.isEnabled &&
        isV2Enabled == other.isV2Enabled &&
        messageTemplates == other.messageTemplates;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, attachments.hashCode);
    _$hash = $jc(_$hash, cardBuilder.hashCode);
    _$hash = $jc(_$hash, isEnabled.hashCode);
    _$hash = $jc(_$hash, isV2Enabled.hashCode);
    _$hash = $jc(_$hash, messageTemplates.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GiftingSettings')
          ..add('attachments', attachments)
          ..add('cardBuilder', cardBuilder)
          ..add('isEnabled', isEnabled)
          ..add('isV2Enabled', isV2Enabled)
          ..add('messageTemplates', messageTemplates))
        .toString();
  }
}

class GiftingSettingsBuilder
    implements Builder<GiftingSettings, GiftingSettingsBuilder> {
  _$GiftingSettings? _$v;

  GiftingAttachmentsBuilder? _attachments;
  GiftingAttachmentsBuilder get attachments =>
      _$this._attachments ??= GiftingAttachmentsBuilder();
  set attachments(GiftingAttachmentsBuilder? attachments) =>
      _$this._attachments = attachments;

  MapBuilder<String, JsonObject?>? _cardBuilder;
  MapBuilder<String, JsonObject?> get cardBuilder =>
      _$this._cardBuilder ??= MapBuilder<String, JsonObject?>();
  set cardBuilder(MapBuilder<String, JsonObject?>? cardBuilder) =>
      _$this._cardBuilder = cardBuilder;

  bool? _isEnabled;
  bool? get isEnabled => _$this._isEnabled;
  set isEnabled(bool? isEnabled) => _$this._isEnabled = isEnabled;

  bool? _isV2Enabled;
  bool? get isV2Enabled => _$this._isV2Enabled;
  set isV2Enabled(bool? isV2Enabled) => _$this._isV2Enabled = isV2Enabled;

  GiftingMessageTemplatesBuilder? _messageTemplates;
  GiftingMessageTemplatesBuilder get messageTemplates =>
      _$this._messageTemplates ??= GiftingMessageTemplatesBuilder();
  set messageTemplates(GiftingMessageTemplatesBuilder? messageTemplates) =>
      _$this._messageTemplates = messageTemplates;

  GiftingSettingsBuilder() {
    GiftingSettings._defaults(this);
  }

  GiftingSettingsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _attachments = $v.attachments?.toBuilder();
      _cardBuilder = $v.cardBuilder?.toBuilder();
      _isEnabled = $v.isEnabled;
      _isV2Enabled = $v.isV2Enabled;
      _messageTemplates = $v.messageTemplates?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GiftingSettings other) {
    _$v = other as _$GiftingSettings;
  }

  @override
  void update(void Function(GiftingSettingsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GiftingSettings build() => _build();

  _$GiftingSettings _build() {
    _$GiftingSettings _$result;
    try {
      _$result =
          _$v ??
          _$GiftingSettings._(
            attachments: _attachments?.build(),
            cardBuilder: _cardBuilder?.build(),
            isEnabled: isEnabled,
            isV2Enabled: isV2Enabled,
            messageTemplates: _messageTemplates?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'attachments';
        _attachments?.build();
        _$failedField = 'cardBuilder';
        _cardBuilder?.build();

        _$failedField = 'messageTemplates';
        _messageTemplates?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'GiftingSettings',
          _$failedField,
          e.toString(),
        );
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
