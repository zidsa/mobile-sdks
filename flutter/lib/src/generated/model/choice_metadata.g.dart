// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'choice_metadata.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ChoiceMetadata extends ChoiceMetadata {
  @override
  final String? id;
  @override
  final String? type;
  @override
  final String? typeValue;
  @override
  final JsonObject? value;

  factory _$ChoiceMetadata([void Function(ChoiceMetadataBuilder)? updates]) =>
      (ChoiceMetadataBuilder()..update(updates))._build();

  _$ChoiceMetadata._({this.id, this.type, this.typeValue, this.value})
    : super._();
  @override
  ChoiceMetadata rebuild(void Function(ChoiceMetadataBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ChoiceMetadataBuilder toBuilder() => ChoiceMetadataBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ChoiceMetadata &&
        id == other.id &&
        type == other.type &&
        typeValue == other.typeValue &&
        value == other.value;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, typeValue.hashCode);
    _$hash = $jc(_$hash, value.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ChoiceMetadata')
          ..add('id', id)
          ..add('type', type)
          ..add('typeValue', typeValue)
          ..add('value', value))
        .toString();
  }
}

class ChoiceMetadataBuilder
    implements Builder<ChoiceMetadata, ChoiceMetadataBuilder> {
  _$ChoiceMetadata? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _type;
  String? get type => _$this._type;
  set type(String? type) => _$this._type = type;

  String? _typeValue;
  String? get typeValue => _$this._typeValue;
  set typeValue(String? typeValue) => _$this._typeValue = typeValue;

  JsonObject? _value;
  JsonObject? get value => _$this._value;
  set value(JsonObject? value) => _$this._value = value;

  ChoiceMetadataBuilder() {
    ChoiceMetadata._defaults(this);
  }

  ChoiceMetadataBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _type = $v.type;
      _typeValue = $v.typeValue;
      _value = $v.value;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ChoiceMetadata other) {
    _$v = other as _$ChoiceMetadata;
  }

  @override
  void update(void Function(ChoiceMetadataBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ChoiceMetadata build() => _build();

  _$ChoiceMetadata _build() {
    final _$result =
        _$v ??
        _$ChoiceMetadata._(
          id: id,
          type: type,
          typeValue: typeValue,
          value: value,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
