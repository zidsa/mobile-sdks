// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'conversion_event_shipping.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ConversionEventShipping extends ConversionEventShipping {
  @override
  final ConversionEventShippingAddress? address;

  factory _$ConversionEventShipping([
    void Function(ConversionEventShippingBuilder)? updates,
  ]) => (ConversionEventShippingBuilder()..update(updates))._build();

  _$ConversionEventShipping._({this.address}) : super._();
  @override
  ConversionEventShipping rebuild(
    void Function(ConversionEventShippingBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ConversionEventShippingBuilder toBuilder() =>
      ConversionEventShippingBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ConversionEventShipping && address == other.address;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, address.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'ConversionEventShipping',
    )..add('address', address)).toString();
  }
}

class ConversionEventShippingBuilder
    implements
        Builder<ConversionEventShipping, ConversionEventShippingBuilder> {
  _$ConversionEventShipping? _$v;

  ConversionEventShippingAddressBuilder? _address;
  ConversionEventShippingAddressBuilder get address =>
      _$this._address ??= ConversionEventShippingAddressBuilder();
  set address(ConversionEventShippingAddressBuilder? address) =>
      _$this._address = address;

  ConversionEventShippingBuilder() {
    ConversionEventShipping._defaults(this);
  }

  ConversionEventShippingBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _address = $v.address?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ConversionEventShipping other) {
    _$v = other as _$ConversionEventShipping;
  }

  @override
  void update(void Function(ConversionEventShippingBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ConversionEventShipping build() => _build();

  _$ConversionEventShipping _build() {
    _$ConversionEventShipping _$result;
    try {
      _$result = _$v ?? _$ConversionEventShipping._(address: _address?.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'address';
        _address?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ConversionEventShipping',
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
