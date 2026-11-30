// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'return_configuration.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ReturnConfiguration extends ReturnConfiguration {
  @override
  final ReturnShippingFee? fee;
  @override
  final BuiltList<ReturnConfigurationProduct> products;
  @override
  final BuiltList<ReturnReason> reasons;
  @override
  final String? returnPolicy;

  factory _$ReturnConfiguration([
    void Function(ReturnConfigurationBuilder)? updates,
  ]) => (ReturnConfigurationBuilder()..update(updates))._build();

  _$ReturnConfiguration._({
    this.fee,
    required this.products,
    required this.reasons,
    this.returnPolicy,
  }) : super._();
  @override
  ReturnConfiguration rebuild(
    void Function(ReturnConfigurationBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ReturnConfigurationBuilder toBuilder() =>
      ReturnConfigurationBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ReturnConfiguration &&
        fee == other.fee &&
        products == other.products &&
        reasons == other.reasons &&
        returnPolicy == other.returnPolicy;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, fee.hashCode);
    _$hash = $jc(_$hash, products.hashCode);
    _$hash = $jc(_$hash, reasons.hashCode);
    _$hash = $jc(_$hash, returnPolicy.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ReturnConfiguration')
          ..add('fee', fee)
          ..add('products', products)
          ..add('reasons', reasons)
          ..add('returnPolicy', returnPolicy))
        .toString();
  }
}

class ReturnConfigurationBuilder
    implements Builder<ReturnConfiguration, ReturnConfigurationBuilder> {
  _$ReturnConfiguration? _$v;

  ReturnShippingFeeBuilder? _fee;
  ReturnShippingFeeBuilder get fee =>
      _$this._fee ??= ReturnShippingFeeBuilder();
  set fee(ReturnShippingFeeBuilder? fee) => _$this._fee = fee;

  ListBuilder<ReturnConfigurationProduct>? _products;
  ListBuilder<ReturnConfigurationProduct> get products =>
      _$this._products ??= ListBuilder<ReturnConfigurationProduct>();
  set products(ListBuilder<ReturnConfigurationProduct>? products) =>
      _$this._products = products;

  ListBuilder<ReturnReason>? _reasons;
  ListBuilder<ReturnReason> get reasons =>
      _$this._reasons ??= ListBuilder<ReturnReason>();
  set reasons(ListBuilder<ReturnReason>? reasons) => _$this._reasons = reasons;

  String? _returnPolicy;
  String? get returnPolicy => _$this._returnPolicy;
  set returnPolicy(String? returnPolicy) => _$this._returnPolicy = returnPolicy;

  ReturnConfigurationBuilder() {
    ReturnConfiguration._defaults(this);
  }

  ReturnConfigurationBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _fee = $v.fee?.toBuilder();
      _products = $v.products.toBuilder();
      _reasons = $v.reasons.toBuilder();
      _returnPolicy = $v.returnPolicy;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ReturnConfiguration other) {
    _$v = other as _$ReturnConfiguration;
  }

  @override
  void update(void Function(ReturnConfigurationBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ReturnConfiguration build() => _build();

  _$ReturnConfiguration _build() {
    _$ReturnConfiguration _$result;
    try {
      _$result =
          _$v ??
          _$ReturnConfiguration._(
            fee: _fee?.build(),
            products: products.build(),
            reasons: reasons.build(),
            returnPolicy: returnPolicy,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'fee';
        _fee?.build();
        _$failedField = 'products';
        products.build();
        _$failedField = 'reasons';
        reasons.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ReturnConfiguration',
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
