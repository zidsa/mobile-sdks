// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'selected_option.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SelectedOption extends SelectedOption {
  @override
  final String label;
  @override
  final String name;

  factory _$SelectedOption([void Function(SelectedOptionBuilder)? updates]) =>
      (SelectedOptionBuilder()..update(updates))._build();

  _$SelectedOption._({required this.label, required this.name}) : super._();
  @override
  SelectedOption rebuild(void Function(SelectedOptionBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SelectedOptionBuilder toBuilder() => SelectedOptionBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SelectedOption &&
        label == other.label &&
        name == other.name;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, label.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SelectedOption')
          ..add('label', label)
          ..add('name', name))
        .toString();
  }
}

class SelectedOptionBuilder
    implements Builder<SelectedOption, SelectedOptionBuilder> {
  _$SelectedOption? _$v;

  String? _label;
  String? get label => _$this._label;
  set label(String? label) => _$this._label = label;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  SelectedOptionBuilder() {
    SelectedOption._defaults(this);
  }

  SelectedOptionBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _label = $v.label;
      _name = $v.name;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SelectedOption other) {
    _$v = other as _$SelectedOption;
  }

  @override
  void update(void Function(SelectedOptionBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SelectedOption build() => _build();

  _$SelectedOption _build() {
    final _$result =
        _$v ??
        _$SelectedOption._(
          label: BuiltValueNullFieldError.checkNotNull(
            label,
            r'SelectedOption',
            'label',
          ),
          name: BuiltValueNullFieldError.checkNotNull(
            name,
            r'SelectedOption',
            'name',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
