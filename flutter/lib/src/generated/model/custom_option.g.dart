// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'custom_option.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CustomOption extends CustomOption {
  @override
  final String groupId;
  @override
  final JsonObject? priceSettings;
  @override
  final JsonObject? type;
  @override
  final JsonObject? value;

  factory _$CustomOption([void Function(CustomOptionBuilder)? updates]) =>
      (CustomOptionBuilder()..update(updates))._build();

  _$CustomOption._({
    required this.groupId,
    this.priceSettings,
    this.type,
    this.value,
  }) : super._();
  @override
  CustomOption rebuild(void Function(CustomOptionBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CustomOptionBuilder toBuilder() => CustomOptionBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CustomOption &&
        groupId == other.groupId &&
        priceSettings == other.priceSettings &&
        type == other.type &&
        value == other.value;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, groupId.hashCode);
    _$hash = $jc(_$hash, priceSettings.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, value.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CustomOption')
          ..add('groupId', groupId)
          ..add('priceSettings', priceSettings)
          ..add('type', type)
          ..add('value', value))
        .toString();
  }
}

class CustomOptionBuilder
    implements Builder<CustomOption, CustomOptionBuilder> {
  _$CustomOption? _$v;

  String? _groupId;
  String? get groupId => _$this._groupId;
  set groupId(String? groupId) => _$this._groupId = groupId;

  JsonObject? _priceSettings;
  JsonObject? get priceSettings => _$this._priceSettings;
  set priceSettings(JsonObject? priceSettings) =>
      _$this._priceSettings = priceSettings;

  JsonObject? _type;
  JsonObject? get type => _$this._type;
  set type(JsonObject? type) => _$this._type = type;

  JsonObject? _value;
  JsonObject? get value => _$this._value;
  set value(JsonObject? value) => _$this._value = value;

  CustomOptionBuilder() {
    CustomOption._defaults(this);
  }

  CustomOptionBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _groupId = $v.groupId;
      _priceSettings = $v.priceSettings;
      _type = $v.type;
      _value = $v.value;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CustomOption other) {
    _$v = other as _$CustomOption;
  }

  @override
  void update(void Function(CustomOptionBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CustomOption build() => _build();

  _$CustomOption _build() {
    final _$result =
        _$v ??
        _$CustomOption._(
          groupId: BuiltValueNullFieldError.checkNotNull(
            groupId,
            r'CustomOption',
            'groupId',
          ),
          priceSettings: priceSettings,
          type: type,
          value: value,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
