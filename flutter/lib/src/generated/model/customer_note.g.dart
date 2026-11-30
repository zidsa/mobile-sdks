// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_note.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CustomerNote extends CustomerNote {
  @override
  final bool? enabled;
  @override
  final String? placeholder;
  @override
  final String? title;

  factory _$CustomerNote([void Function(CustomerNoteBuilder)? updates]) =>
      (CustomerNoteBuilder()..update(updates))._build();

  _$CustomerNote._({this.enabled, this.placeholder, this.title}) : super._();
  @override
  CustomerNote rebuild(void Function(CustomerNoteBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CustomerNoteBuilder toBuilder() => CustomerNoteBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CustomerNote &&
        enabled == other.enabled &&
        placeholder == other.placeholder &&
        title == other.title;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, enabled.hashCode);
    _$hash = $jc(_$hash, placeholder.hashCode);
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CustomerNote')
          ..add('enabled', enabled)
          ..add('placeholder', placeholder)
          ..add('title', title))
        .toString();
  }
}

class CustomerNoteBuilder
    implements Builder<CustomerNote, CustomerNoteBuilder> {
  _$CustomerNote? _$v;

  bool? _enabled;
  bool? get enabled => _$this._enabled;
  set enabled(bool? enabled) => _$this._enabled = enabled;

  String? _placeholder;
  String? get placeholder => _$this._placeholder;
  set placeholder(String? placeholder) => _$this._placeholder = placeholder;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  CustomerNoteBuilder() {
    CustomerNote._defaults(this);
  }

  CustomerNoteBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _enabled = $v.enabled;
      _placeholder = $v.placeholder;
      _title = $v.title;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CustomerNote other) {
    _$v = other as _$CustomerNote;
  }

  @override
  void update(void Function(CustomerNoteBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CustomerNote build() => _build();

  _$CustomerNote _build() {
    final _$result =
        _$v ??
        _$CustomerNote._(
          enabled: enabled,
          placeholder: placeholder,
          title: title,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
