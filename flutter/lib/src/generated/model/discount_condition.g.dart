// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'discount_condition.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$DiscountCondition extends DiscountCondition {
  @override
  final String field;
  @override
  final String operator_;
  @override
  final BuiltList<String>? productIds;
  @override
  final JsonObject? value;

  factory _$DiscountCondition([
    void Function(DiscountConditionBuilder)? updates,
  ]) => (DiscountConditionBuilder()..update(updates))._build();

  _$DiscountCondition._({
    required this.field,
    required this.operator_,
    this.productIds,
    this.value,
  }) : super._();
  @override
  DiscountCondition rebuild(void Function(DiscountConditionBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  DiscountConditionBuilder toBuilder() =>
      DiscountConditionBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DiscountCondition &&
        field == other.field &&
        operator_ == other.operator_ &&
        productIds == other.productIds &&
        value == other.value;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, field.hashCode);
    _$hash = $jc(_$hash, operator_.hashCode);
    _$hash = $jc(_$hash, productIds.hashCode);
    _$hash = $jc(_$hash, value.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'DiscountCondition')
          ..add('field', field)
          ..add('operator_', operator_)
          ..add('productIds', productIds)
          ..add('value', value))
        .toString();
  }
}

class DiscountConditionBuilder
    implements Builder<DiscountCondition, DiscountConditionBuilder> {
  _$DiscountCondition? _$v;

  String? _field;
  String? get field => _$this._field;
  set field(String? field) => _$this._field = field;

  String? _operator_;
  String? get operator_ => _$this._operator_;
  set operator_(String? operator_) => _$this._operator_ = operator_;

  ListBuilder<String>? _productIds;
  ListBuilder<String> get productIds =>
      _$this._productIds ??= ListBuilder<String>();
  set productIds(ListBuilder<String>? productIds) =>
      _$this._productIds = productIds;

  JsonObject? _value;
  JsonObject? get value => _$this._value;
  set value(JsonObject? value) => _$this._value = value;

  DiscountConditionBuilder() {
    DiscountCondition._defaults(this);
  }

  DiscountConditionBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _field = $v.field;
      _operator_ = $v.operator_;
      _productIds = $v.productIds?.toBuilder();
      _value = $v.value;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DiscountCondition other) {
    _$v = other as _$DiscountCondition;
  }

  @override
  void update(void Function(DiscountConditionBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  DiscountCondition build() => _build();

  _$DiscountCondition _build() {
    _$DiscountCondition _$result;
    try {
      _$result =
          _$v ??
          _$DiscountCondition._(
            field: BuiltValueNullFieldError.checkNotNull(
              field,
              r'DiscountCondition',
              'field',
            ),
            operator_: BuiltValueNullFieldError.checkNotNull(
              operator_,
              r'DiscountCondition',
              'operator_',
            ),
            productIds: _productIds?.build(),
            value: value,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'productIds';
        _productIds?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'DiscountCondition',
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
