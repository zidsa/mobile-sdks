// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'custom_option_field.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CustomOptionField extends CustomOptionField {
  @override
  final bool canChooseMultipleOptions;
  @override
  final BuiltList<CustomOptionFieldChoice>? choices;
  @override
  final int? displayOrder;
  @override
  final String? hint;
  @override
  final String id;
  @override
  final bool isRequired;
  @override
  final String? label;
  @override
  final int? maxChoices;
  @override
  final int? minChoices;
  @override
  final CustomOptionFieldType type;

  factory _$CustomOptionField([
    void Function(CustomOptionFieldBuilder)? updates,
  ]) => (CustomOptionFieldBuilder()..update(updates))._build();

  _$CustomOptionField._({
    required this.canChooseMultipleOptions,
    this.choices,
    this.displayOrder,
    this.hint,
    required this.id,
    required this.isRequired,
    this.label,
    this.maxChoices,
    this.minChoices,
    required this.type,
  }) : super._();
  @override
  CustomOptionField rebuild(void Function(CustomOptionFieldBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CustomOptionFieldBuilder toBuilder() =>
      CustomOptionFieldBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CustomOptionField &&
        canChooseMultipleOptions == other.canChooseMultipleOptions &&
        choices == other.choices &&
        displayOrder == other.displayOrder &&
        hint == other.hint &&
        id == other.id &&
        isRequired == other.isRequired &&
        label == other.label &&
        maxChoices == other.maxChoices &&
        minChoices == other.minChoices &&
        type == other.type;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, canChooseMultipleOptions.hashCode);
    _$hash = $jc(_$hash, choices.hashCode);
    _$hash = $jc(_$hash, displayOrder.hashCode);
    _$hash = $jc(_$hash, hint.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, isRequired.hashCode);
    _$hash = $jc(_$hash, label.hashCode);
    _$hash = $jc(_$hash, maxChoices.hashCode);
    _$hash = $jc(_$hash, minChoices.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CustomOptionField')
          ..add('canChooseMultipleOptions', canChooseMultipleOptions)
          ..add('choices', choices)
          ..add('displayOrder', displayOrder)
          ..add('hint', hint)
          ..add('id', id)
          ..add('isRequired', isRequired)
          ..add('label', label)
          ..add('maxChoices', maxChoices)
          ..add('minChoices', minChoices)
          ..add('type', type))
        .toString();
  }
}

class CustomOptionFieldBuilder
    implements Builder<CustomOptionField, CustomOptionFieldBuilder> {
  _$CustomOptionField? _$v;

  bool? _canChooseMultipleOptions;
  bool? get canChooseMultipleOptions => _$this._canChooseMultipleOptions;
  set canChooseMultipleOptions(bool? canChooseMultipleOptions) =>
      _$this._canChooseMultipleOptions = canChooseMultipleOptions;

  ListBuilder<CustomOptionFieldChoice>? _choices;
  ListBuilder<CustomOptionFieldChoice> get choices =>
      _$this._choices ??= ListBuilder<CustomOptionFieldChoice>();
  set choices(ListBuilder<CustomOptionFieldChoice>? choices) =>
      _$this._choices = choices;

  int? _displayOrder;
  int? get displayOrder => _$this._displayOrder;
  set displayOrder(int? displayOrder) => _$this._displayOrder = displayOrder;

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

  int? _maxChoices;
  int? get maxChoices => _$this._maxChoices;
  set maxChoices(int? maxChoices) => _$this._maxChoices = maxChoices;

  int? _minChoices;
  int? get minChoices => _$this._minChoices;
  set minChoices(int? minChoices) => _$this._minChoices = minChoices;

  CustomOptionFieldType? _type;
  CustomOptionFieldType? get type => _$this._type;
  set type(CustomOptionFieldType? type) => _$this._type = type;

  CustomOptionFieldBuilder() {
    CustomOptionField._defaults(this);
  }

  CustomOptionFieldBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _canChooseMultipleOptions = $v.canChooseMultipleOptions;
      _choices = $v.choices?.toBuilder();
      _displayOrder = $v.displayOrder;
      _hint = $v.hint;
      _id = $v.id;
      _isRequired = $v.isRequired;
      _label = $v.label;
      _maxChoices = $v.maxChoices;
      _minChoices = $v.minChoices;
      _type = $v.type;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CustomOptionField other) {
    _$v = other as _$CustomOptionField;
  }

  @override
  void update(void Function(CustomOptionFieldBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CustomOptionField build() => _build();

  _$CustomOptionField _build() {
    _$CustomOptionField _$result;
    try {
      _$result =
          _$v ??
          _$CustomOptionField._(
            canChooseMultipleOptions: BuiltValueNullFieldError.checkNotNull(
              canChooseMultipleOptions,
              r'CustomOptionField',
              'canChooseMultipleOptions',
            ),
            choices: _choices?.build(),
            displayOrder: displayOrder,
            hint: hint,
            id: BuiltValueNullFieldError.checkNotNull(
              id,
              r'CustomOptionField',
              'id',
            ),
            isRequired: BuiltValueNullFieldError.checkNotNull(
              isRequired,
              r'CustomOptionField',
              'isRequired',
            ),
            label: label,
            maxChoices: maxChoices,
            minChoices: minChoices,
            type: BuiltValueNullFieldError.checkNotNull(
              type,
              r'CustomOptionField',
              'type',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'choices';
        _choices?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'CustomOptionField',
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
