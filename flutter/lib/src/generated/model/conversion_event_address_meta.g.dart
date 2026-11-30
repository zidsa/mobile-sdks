// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'conversion_event_address_meta.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ConversionEventAddressMeta extends ConversionEventAddressMeta {
  @override
  final String? postcode;

  factory _$ConversionEventAddressMeta([
    void Function(ConversionEventAddressMetaBuilder)? updates,
  ]) => (ConversionEventAddressMetaBuilder()..update(updates))._build();

  _$ConversionEventAddressMeta._({this.postcode}) : super._();
  @override
  ConversionEventAddressMeta rebuild(
    void Function(ConversionEventAddressMetaBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ConversionEventAddressMetaBuilder toBuilder() =>
      ConversionEventAddressMetaBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ConversionEventAddressMeta && postcode == other.postcode;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, postcode.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'ConversionEventAddressMeta',
    )..add('postcode', postcode)).toString();
  }
}

class ConversionEventAddressMetaBuilder
    implements
        Builder<ConversionEventAddressMeta, ConversionEventAddressMetaBuilder> {
  _$ConversionEventAddressMeta? _$v;

  String? _postcode;
  String? get postcode => _$this._postcode;
  set postcode(String? postcode) => _$this._postcode = postcode;

  ConversionEventAddressMetaBuilder() {
    ConversionEventAddressMeta._defaults(this);
  }

  ConversionEventAddressMetaBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _postcode = $v.postcode;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ConversionEventAddressMeta other) {
    _$v = other as _$ConversionEventAddressMeta;
  }

  @override
  void update(void Function(ConversionEventAddressMetaBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ConversionEventAddressMeta build() => _build();

  _$ConversionEventAddressMeta _build() {
    final _$result = _$v ?? _$ConversionEventAddressMeta._(postcode: postcode);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
