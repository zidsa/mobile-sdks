// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shipping.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Shipping extends Shipping {
  @override
  final ShippingAddress? address;
  @override
  final CustomerModelsShippingMethod method;

  factory _$Shipping([void Function(ShippingBuilder)? updates]) =>
      (ShippingBuilder()..update(updates))._build();

  _$Shipping._({this.address, required this.method}) : super._();
  @override
  Shipping rebuild(void Function(ShippingBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ShippingBuilder toBuilder() => ShippingBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Shipping &&
        address == other.address &&
        method == other.method;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, address.hashCode);
    _$hash = $jc(_$hash, method.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Shipping')
          ..add('address', address)
          ..add('method', method))
        .toString();
  }
}

class ShippingBuilder implements Builder<Shipping, ShippingBuilder> {
  _$Shipping? _$v;

  ShippingAddressBuilder? _address;
  ShippingAddressBuilder get address =>
      _$this._address ??= ShippingAddressBuilder();
  set address(ShippingAddressBuilder? address) => _$this._address = address;

  CustomerModelsShippingMethodBuilder? _method;
  CustomerModelsShippingMethodBuilder get method =>
      _$this._method ??= CustomerModelsShippingMethodBuilder();
  set method(CustomerModelsShippingMethodBuilder? method) =>
      _$this._method = method;

  ShippingBuilder() {
    Shipping._defaults(this);
  }

  ShippingBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _address = $v.address?.toBuilder();
      _method = $v.method.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Shipping other) {
    _$v = other as _$Shipping;
  }

  @override
  void update(void Function(ShippingBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Shipping build() => _build();

  _$Shipping _build() {
    _$Shipping _$result;
    try {
      _$result =
          _$v ??
          _$Shipping._(address: _address?.build(), method: method.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'address';
        _address?.build();
        _$failedField = 'method';
        method.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'Shipping',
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
