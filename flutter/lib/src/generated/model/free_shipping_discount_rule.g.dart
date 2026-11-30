// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'free_shipping_discount_rule.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$FreeShippingDiscountRule extends FreeShippingDiscountRule {
  @override
  final String? code;
  @override
  final BuiltList<BuiltMap<String, JsonObject?>?>? shippingCitiesCondition;
  @override
  final FreeShippingSubtotalCondition? subtotalCondition;

  factory _$FreeShippingDiscountRule([
    void Function(FreeShippingDiscountRuleBuilder)? updates,
  ]) => (FreeShippingDiscountRuleBuilder()..update(updates))._build();

  _$FreeShippingDiscountRule._({
    this.code,
    this.shippingCitiesCondition,
    this.subtotalCondition,
  }) : super._();
  @override
  FreeShippingDiscountRule rebuild(
    void Function(FreeShippingDiscountRuleBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  FreeShippingDiscountRuleBuilder toBuilder() =>
      FreeShippingDiscountRuleBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is FreeShippingDiscountRule &&
        code == other.code &&
        shippingCitiesCondition == other.shippingCitiesCondition &&
        subtotalCondition == other.subtotalCondition;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, shippingCitiesCondition.hashCode);
    _$hash = $jc(_$hash, subtotalCondition.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'FreeShippingDiscountRule')
          ..add('code', code)
          ..add('shippingCitiesCondition', shippingCitiesCondition)
          ..add('subtotalCondition', subtotalCondition))
        .toString();
  }
}

class FreeShippingDiscountRuleBuilder
    implements
        Builder<FreeShippingDiscountRule, FreeShippingDiscountRuleBuilder> {
  _$FreeShippingDiscountRule? _$v;

  String? _code;
  String? get code => _$this._code;
  set code(String? code) => _$this._code = code;

  ListBuilder<BuiltMap<String, JsonObject?>?>? _shippingCitiesCondition;
  ListBuilder<BuiltMap<String, JsonObject?>?> get shippingCitiesCondition =>
      _$this._shippingCitiesCondition ??=
          ListBuilder<BuiltMap<String, JsonObject?>?>();
  set shippingCitiesCondition(
    ListBuilder<BuiltMap<String, JsonObject?>?>? shippingCitiesCondition,
  ) => _$this._shippingCitiesCondition = shippingCitiesCondition;

  FreeShippingSubtotalConditionBuilder? _subtotalCondition;
  FreeShippingSubtotalConditionBuilder get subtotalCondition =>
      _$this._subtotalCondition ??= FreeShippingSubtotalConditionBuilder();
  set subtotalCondition(
    FreeShippingSubtotalConditionBuilder? subtotalCondition,
  ) => _$this._subtotalCondition = subtotalCondition;

  FreeShippingDiscountRuleBuilder() {
    FreeShippingDiscountRule._defaults(this);
  }

  FreeShippingDiscountRuleBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _code = $v.code;
      _shippingCitiesCondition = $v.shippingCitiesCondition?.toBuilder();
      _subtotalCondition = $v.subtotalCondition?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(FreeShippingDiscountRule other) {
    _$v = other as _$FreeShippingDiscountRule;
  }

  @override
  void update(void Function(FreeShippingDiscountRuleBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  FreeShippingDiscountRule build() => _build();

  _$FreeShippingDiscountRule _build() {
    _$FreeShippingDiscountRule _$result;
    try {
      _$result =
          _$v ??
          _$FreeShippingDiscountRule._(
            code: code,
            shippingCitiesCondition: _shippingCitiesCondition?.build(),
            subtotalCondition: _subtotalCondition?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'shippingCitiesCondition';
        _shippingCitiesCondition?.build();
        _$failedField = 'subtotalCondition';
        _subtotalCondition?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'FreeShippingDiscountRule',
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
