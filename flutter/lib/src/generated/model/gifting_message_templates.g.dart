// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gifting_message_templates.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$GiftingMessageTemplates extends GiftingMessageTemplates {
  @override
  final bool? isEnabled;
  @override
  final BuiltList<String>? items;

  factory _$GiftingMessageTemplates([
    void Function(GiftingMessageTemplatesBuilder)? updates,
  ]) => (GiftingMessageTemplatesBuilder()..update(updates))._build();

  _$GiftingMessageTemplates._({this.isEnabled, this.items}) : super._();
  @override
  GiftingMessageTemplates rebuild(
    void Function(GiftingMessageTemplatesBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  GiftingMessageTemplatesBuilder toBuilder() =>
      GiftingMessageTemplatesBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GiftingMessageTemplates &&
        isEnabled == other.isEnabled &&
        items == other.items;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, isEnabled.hashCode);
    _$hash = $jc(_$hash, items.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GiftingMessageTemplates')
          ..add('isEnabled', isEnabled)
          ..add('items', items))
        .toString();
  }
}

class GiftingMessageTemplatesBuilder
    implements
        Builder<GiftingMessageTemplates, GiftingMessageTemplatesBuilder> {
  _$GiftingMessageTemplates? _$v;

  bool? _isEnabled;
  bool? get isEnabled => _$this._isEnabled;
  set isEnabled(bool? isEnabled) => _$this._isEnabled = isEnabled;

  ListBuilder<String>? _items;
  ListBuilder<String> get items => _$this._items ??= ListBuilder<String>();
  set items(ListBuilder<String>? items) => _$this._items = items;

  GiftingMessageTemplatesBuilder() {
    GiftingMessageTemplates._defaults(this);
  }

  GiftingMessageTemplatesBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _isEnabled = $v.isEnabled;
      _items = $v.items?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GiftingMessageTemplates other) {
    _$v = other as _$GiftingMessageTemplates;
  }

  @override
  void update(void Function(GiftingMessageTemplatesBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GiftingMessageTemplates build() => _build();

  _$GiftingMessageTemplates _build() {
    _$GiftingMessageTemplates _$result;
    try {
      _$result =
          _$v ??
          _$GiftingMessageTemplates._(
            isEnabled: isEnabled,
            items: _items?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'items';
        _items?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'GiftingMessageTemplates',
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
