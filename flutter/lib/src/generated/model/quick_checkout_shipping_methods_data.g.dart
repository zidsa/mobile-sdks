// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quick_checkout_shipping_methods_data.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$QuickCheckoutShippingMethodsData
    extends QuickCheckoutShippingMethodsData {
  @override
  final BuiltList<JsonObject?> shippingMethods;

  factory _$QuickCheckoutShippingMethodsData([
    void Function(QuickCheckoutShippingMethodsDataBuilder)? updates,
  ]) => (QuickCheckoutShippingMethodsDataBuilder()..update(updates))._build();

  _$QuickCheckoutShippingMethodsData._({required this.shippingMethods})
    : super._();
  @override
  QuickCheckoutShippingMethodsData rebuild(
    void Function(QuickCheckoutShippingMethodsDataBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  QuickCheckoutShippingMethodsDataBuilder toBuilder() =>
      QuickCheckoutShippingMethodsDataBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is QuickCheckoutShippingMethodsData &&
        shippingMethods == other.shippingMethods;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, shippingMethods.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'QuickCheckoutShippingMethodsData',
    )..add('shippingMethods', shippingMethods)).toString();
  }
}

class QuickCheckoutShippingMethodsDataBuilder
    implements
        Builder<
          QuickCheckoutShippingMethodsData,
          QuickCheckoutShippingMethodsDataBuilder
        > {
  _$QuickCheckoutShippingMethodsData? _$v;

  ListBuilder<JsonObject?>? _shippingMethods;
  ListBuilder<JsonObject?> get shippingMethods =>
      _$this._shippingMethods ??= ListBuilder<JsonObject?>();
  set shippingMethods(ListBuilder<JsonObject?>? shippingMethods) =>
      _$this._shippingMethods = shippingMethods;

  QuickCheckoutShippingMethodsDataBuilder() {
    QuickCheckoutShippingMethodsData._defaults(this);
  }

  QuickCheckoutShippingMethodsDataBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _shippingMethods = $v.shippingMethods.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(QuickCheckoutShippingMethodsData other) {
    _$v = other as _$QuickCheckoutShippingMethodsData;
  }

  @override
  void update(void Function(QuickCheckoutShippingMethodsDataBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  QuickCheckoutShippingMethodsData build() => _build();

  _$QuickCheckoutShippingMethodsData _build() {
    _$QuickCheckoutShippingMethodsData _$result;
    try {
      _$result =
          _$v ??
          _$QuickCheckoutShippingMethodsData._(
            shippingMethods: shippingMethods.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'shippingMethods';
        shippingMethods.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'QuickCheckoutShippingMethodsData',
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
