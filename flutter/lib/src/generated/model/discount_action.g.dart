// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'discount_action.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$DiscountAction extends DiscountAction {
  @override
  final String field;
  @override
  final int? multiplier;
  @override
  final BuiltList<String>? productIds;
  @override
  final int? productsQuantity;
  @override
  final String type;
  @override
  final JsonObject? value;

  factory _$DiscountAction([void Function(DiscountActionBuilder)? updates]) =>
      (DiscountActionBuilder()..update(updates))._build();

  _$DiscountAction._({
    required this.field,
    this.multiplier,
    this.productIds,
    this.productsQuantity,
    required this.type,
    this.value,
  }) : super._();
  @override
  DiscountAction rebuild(void Function(DiscountActionBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  DiscountActionBuilder toBuilder() => DiscountActionBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DiscountAction &&
        field == other.field &&
        multiplier == other.multiplier &&
        productIds == other.productIds &&
        productsQuantity == other.productsQuantity &&
        type == other.type &&
        value == other.value;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, field.hashCode);
    _$hash = $jc(_$hash, multiplier.hashCode);
    _$hash = $jc(_$hash, productIds.hashCode);
    _$hash = $jc(_$hash, productsQuantity.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, value.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'DiscountAction')
          ..add('field', field)
          ..add('multiplier', multiplier)
          ..add('productIds', productIds)
          ..add('productsQuantity', productsQuantity)
          ..add('type', type)
          ..add('value', value))
        .toString();
  }
}

class DiscountActionBuilder
    implements Builder<DiscountAction, DiscountActionBuilder> {
  _$DiscountAction? _$v;

  String? _field;
  String? get field => _$this._field;
  set field(String? field) => _$this._field = field;

  int? _multiplier;
  int? get multiplier => _$this._multiplier;
  set multiplier(int? multiplier) => _$this._multiplier = multiplier;

  ListBuilder<String>? _productIds;
  ListBuilder<String> get productIds =>
      _$this._productIds ??= ListBuilder<String>();
  set productIds(ListBuilder<String>? productIds) =>
      _$this._productIds = productIds;

  int? _productsQuantity;
  int? get productsQuantity => _$this._productsQuantity;
  set productsQuantity(int? productsQuantity) =>
      _$this._productsQuantity = productsQuantity;

  String? _type;
  String? get type => _$this._type;
  set type(String? type) => _$this._type = type;

  JsonObject? _value;
  JsonObject? get value => _$this._value;
  set value(JsonObject? value) => _$this._value = value;

  DiscountActionBuilder() {
    DiscountAction._defaults(this);
  }

  DiscountActionBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _field = $v.field;
      _multiplier = $v.multiplier;
      _productIds = $v.productIds?.toBuilder();
      _productsQuantity = $v.productsQuantity;
      _type = $v.type;
      _value = $v.value;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DiscountAction other) {
    _$v = other as _$DiscountAction;
  }

  @override
  void update(void Function(DiscountActionBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  DiscountAction build() => _build();

  _$DiscountAction _build() {
    _$DiscountAction _$result;
    try {
      _$result =
          _$v ??
          _$DiscountAction._(
            field: BuiltValueNullFieldError.checkNotNull(
              field,
              r'DiscountAction',
              'field',
            ),
            multiplier: multiplier,
            productIds: _productIds?.build(),
            productsQuantity: productsQuantity,
            type: BuiltValueNullFieldError.checkNotNull(
              type,
              r'DiscountAction',
              'type',
            ),
            value: value,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'productIds';
        _productIds?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'DiscountAction',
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
