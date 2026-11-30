// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'conversion_event_shipping_address.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ConversionEventShippingAddress extends ConversionEventShippingAddress {
  @override
  final ConversionEventAddressMeta? meta;

  factory _$ConversionEventShippingAddress([
    void Function(ConversionEventShippingAddressBuilder)? updates,
  ]) => (ConversionEventShippingAddressBuilder()..update(updates))._build();

  _$ConversionEventShippingAddress._({this.meta}) : super._();
  @override
  ConversionEventShippingAddress rebuild(
    void Function(ConversionEventShippingAddressBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ConversionEventShippingAddressBuilder toBuilder() =>
      ConversionEventShippingAddressBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ConversionEventShippingAddress && meta == other.meta;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, meta.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'ConversionEventShippingAddress',
    )..add('meta', meta)).toString();
  }
}

class ConversionEventShippingAddressBuilder
    implements
        Builder<
          ConversionEventShippingAddress,
          ConversionEventShippingAddressBuilder
        > {
  _$ConversionEventShippingAddress? _$v;

  ConversionEventAddressMetaBuilder? _meta;
  ConversionEventAddressMetaBuilder get meta =>
      _$this._meta ??= ConversionEventAddressMetaBuilder();
  set meta(ConversionEventAddressMetaBuilder? meta) => _$this._meta = meta;

  ConversionEventShippingAddressBuilder() {
    ConversionEventShippingAddress._defaults(this);
  }

  ConversionEventShippingAddressBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _meta = $v.meta?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ConversionEventShippingAddress other) {
    _$v = other as _$ConversionEventShippingAddress;
  }

  @override
  void update(void Function(ConversionEventShippingAddressBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ConversionEventShippingAddress build() => _build();

  _$ConversionEventShippingAddress _build() {
    _$ConversionEventShippingAddress _$result;
    try {
      _$result =
          _$v ?? _$ConversionEventShippingAddress._(meta: _meta?.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'meta';
        _meta?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ConversionEventShippingAddress',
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
