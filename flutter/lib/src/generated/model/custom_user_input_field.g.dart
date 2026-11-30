// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'custom_user_input_field.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CustomUserInputField extends CustomUserInputField {
  @override
  final BuiltMap<String, JsonObject?>? configs;
  @override
  final int? displayOrder;
  @override
  final String formattedPrice;
  @override
  final String? hint;
  @override
  final String id;
  @override
  final bool isRequired;
  @override
  final String? label;
  @override
  final num price;
  @override
  final CustomFieldType type;

  factory _$CustomUserInputField([
    void Function(CustomUserInputFieldBuilder)? updates,
  ]) => (CustomUserInputFieldBuilder()..update(updates))._build();

  _$CustomUserInputField._({
    this.configs,
    this.displayOrder,
    required this.formattedPrice,
    this.hint,
    required this.id,
    required this.isRequired,
    this.label,
    required this.price,
    required this.type,
  }) : super._();
  @override
  CustomUserInputField rebuild(
    void Function(CustomUserInputFieldBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  CustomUserInputFieldBuilder toBuilder() =>
      CustomUserInputFieldBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CustomUserInputField &&
        configs == other.configs &&
        displayOrder == other.displayOrder &&
        formattedPrice == other.formattedPrice &&
        hint == other.hint &&
        id == other.id &&
        isRequired == other.isRequired &&
        label == other.label &&
        price == other.price &&
        type == other.type;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, configs.hashCode);
    _$hash = $jc(_$hash, displayOrder.hashCode);
    _$hash = $jc(_$hash, formattedPrice.hashCode);
    _$hash = $jc(_$hash, hint.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, isRequired.hashCode);
    _$hash = $jc(_$hash, label.hashCode);
    _$hash = $jc(_$hash, price.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CustomUserInputField')
          ..add('configs', configs)
          ..add('displayOrder', displayOrder)
          ..add('formattedPrice', formattedPrice)
          ..add('hint', hint)
          ..add('id', id)
          ..add('isRequired', isRequired)
          ..add('label', label)
          ..add('price', price)
          ..add('type', type))
        .toString();
  }
}

class CustomUserInputFieldBuilder
    implements Builder<CustomUserInputField, CustomUserInputFieldBuilder> {
  _$CustomUserInputField? _$v;

  MapBuilder<String, JsonObject?>? _configs;
  MapBuilder<String, JsonObject?> get configs =>
      _$this._configs ??= MapBuilder<String, JsonObject?>();
  set configs(MapBuilder<String, JsonObject?>? configs) =>
      _$this._configs = configs;

  int? _displayOrder;
  int? get displayOrder => _$this._displayOrder;
  set displayOrder(int? displayOrder) => _$this._displayOrder = displayOrder;

  String? _formattedPrice;
  String? get formattedPrice => _$this._formattedPrice;
  set formattedPrice(String? formattedPrice) =>
      _$this._formattedPrice = formattedPrice;

  String? _hint;
  String? get hint => _$this._hint;
  set hint(String? hint) => _$this._hint = hint;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  bool? _isRequired;
  bool? get isRequired => _$this._isRequired;
  set isRequired(bool? isRequired) => _$this._isRequired = isRequired;

  String? _label;
  String? get label => _$this._label;
  set label(String? label) => _$this._label = label;

  num? _price;
  num? get price => _$this._price;
  set price(num? price) => _$this._price = price;

  CustomFieldType? _type;
  CustomFieldType? get type => _$this._type;
  set type(CustomFieldType? type) => _$this._type = type;

  CustomUserInputFieldBuilder() {
    CustomUserInputField._defaults(this);
  }

  CustomUserInputFieldBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _configs = $v.configs?.toBuilder();
      _displayOrder = $v.displayOrder;
      _formattedPrice = $v.formattedPrice;
      _hint = $v.hint;
      _id = $v.id;
      _isRequired = $v.isRequired;
      _label = $v.label;
      _price = $v.price;
      _type = $v.type;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CustomUserInputField other) {
    _$v = other as _$CustomUserInputField;
  }

  @override
  void update(void Function(CustomUserInputFieldBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CustomUserInputField build() => _build();

  _$CustomUserInputField _build() {
    _$CustomUserInputField _$result;
    try {
      _$result =
          _$v ??
          _$CustomUserInputField._(
            configs: _configs?.build(),
            displayOrder: displayOrder,
            formattedPrice: BuiltValueNullFieldError.checkNotNull(
              formattedPrice,
              r'CustomUserInputField',
              'formattedPrice',
            ),
            hint: hint,
            id: BuiltValueNullFieldError.checkNotNull(
              id,
              r'CustomUserInputField',
              'id',
            ),
            isRequired: BuiltValueNullFieldError.checkNotNull(
              isRequired,
              r'CustomUserInputField',
              'isRequired',
            ),
            label: label,
            price: BuiltValueNullFieldError.checkNotNull(
              price,
              r'CustomUserInputField',
              'price',
            ),
            type: BuiltValueNullFieldError.checkNotNull(
              type,
              r'CustomUserInputField',
              'type',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'configs';
        _configs?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'CustomUserInputField',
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
