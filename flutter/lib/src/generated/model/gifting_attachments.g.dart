// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gifting_attachments.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$GiftingAttachments extends GiftingAttachments {
  @override
  final bool? isEnabled;

  factory _$GiftingAttachments([
    void Function(GiftingAttachmentsBuilder)? updates,
  ]) => (GiftingAttachmentsBuilder()..update(updates))._build();

  _$GiftingAttachments._({this.isEnabled}) : super._();
  @override
  GiftingAttachments rebuild(
    void Function(GiftingAttachmentsBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  GiftingAttachmentsBuilder toBuilder() =>
      GiftingAttachmentsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GiftingAttachments && isEnabled == other.isEnabled;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, isEnabled.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'GiftingAttachments',
    )..add('isEnabled', isEnabled)).toString();
  }
}

class GiftingAttachmentsBuilder
    implements Builder<GiftingAttachments, GiftingAttachmentsBuilder> {
  _$GiftingAttachments? _$v;

  bool? _isEnabled;
  bool? get isEnabled => _$this._isEnabled;
  set isEnabled(bool? isEnabled) => _$this._isEnabled = isEnabled;

  GiftingAttachmentsBuilder() {
    GiftingAttachments._defaults(this);
  }

  GiftingAttachmentsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _isEnabled = $v.isEnabled;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GiftingAttachments other) {
    _$v = other as _$GiftingAttachments;
  }

  @override
  void update(void Function(GiftingAttachmentsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GiftingAttachments build() => _build();

  _$GiftingAttachments _build() {
    final _$result = _$v ?? _$GiftingAttachments._(isEnabled: isEnabled);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
