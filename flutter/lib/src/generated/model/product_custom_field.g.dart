// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_custom_field.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ProductCustomField extends ProductCustomField {
  @override
  final String? formattedValue;
  @override
  final String? label;
  @override
  final String? name;
  @override
  final JsonObject? type;
  @override
  final JsonObject? value;

  factory _$ProductCustomField([
    void Function(ProductCustomFieldBuilder)? updates,
  ]) => (ProductCustomFieldBuilder()..update(updates))._build();

  _$ProductCustomField._({
    this.formattedValue,
    this.label,
    this.name,
    this.type,
    this.value,
  }) : super._();
  @override
  ProductCustomField rebuild(
    void Function(ProductCustomFieldBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ProductCustomFieldBuilder toBuilder() =>
      ProductCustomFieldBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ProductCustomField &&
        formattedValue == other.formattedValue &&
        label == other.label &&
        name == other.name &&
        type == other.type &&
        value == other.value;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, formattedValue.hashCode);
    _$hash = $jc(_$hash, label.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, value.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ProductCustomField')
          ..add('formattedValue', formattedValue)
          ..add('label', label)
          ..add('name', name)
          ..add('type', type)
          ..add('value', value))
        .toString();
  }
}

class ProductCustomFieldBuilder
    implements Builder<ProductCustomField, ProductCustomFieldBuilder> {
  _$ProductCustomField? _$v;

  String? _formattedValue;
  String? get formattedValue => _$this._formattedValue;
  set formattedValue(String? formattedValue) =>
      _$this._formattedValue = formattedValue;

  String? _label;
  String? get label => _$this._label;
  set label(String? label) => _$this._label = label;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  JsonObject? _type;
  JsonObject? get type => _$this._type;
  set type(JsonObject? type) => _$this._type = type;

  JsonObject? _value;
  JsonObject? get value => _$this._value;
  set value(JsonObject? value) => _$this._value = value;

  ProductCustomFieldBuilder() {
    ProductCustomField._defaults(this);
  }

  ProductCustomFieldBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _formattedValue = $v.formattedValue;
      _label = $v.label;
      _name = $v.name;
      _type = $v.type;
      _value = $v.value;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ProductCustomField other) {
    _$v = other as _$ProductCustomField;
  }

  @override
  void update(void Function(ProductCustomFieldBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ProductCustomField build() => _build();

  _$ProductCustomField _build() {
    final _$result =
        _$v ??
        _$ProductCustomField._(
          formattedValue: formattedValue,
          label: label,
          name: name,
          type: type,
          value: value,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
