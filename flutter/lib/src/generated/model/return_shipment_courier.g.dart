// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'return_shipment_courier.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ReturnShipmentCourier extends ReturnShipmentCourier {
  @override
  final String logo;
  @override
  final String name;

  factory _$ReturnShipmentCourier([
    void Function(ReturnShipmentCourierBuilder)? updates,
  ]) => (ReturnShipmentCourierBuilder()..update(updates))._build();

  _$ReturnShipmentCourier._({required this.logo, required this.name})
    : super._();
  @override
  ReturnShipmentCourier rebuild(
    void Function(ReturnShipmentCourierBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ReturnShipmentCourierBuilder toBuilder() =>
      ReturnShipmentCourierBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ReturnShipmentCourier &&
        logo == other.logo &&
        name == other.name;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, logo.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ReturnShipmentCourier')
          ..add('logo', logo)
          ..add('name', name))
        .toString();
  }
}

class ReturnShipmentCourierBuilder
    implements Builder<ReturnShipmentCourier, ReturnShipmentCourierBuilder> {
  _$ReturnShipmentCourier? _$v;

  String? _logo;
  String? get logo => _$this._logo;
  set logo(String? logo) => _$this._logo = logo;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  ReturnShipmentCourierBuilder() {
    ReturnShipmentCourier._defaults(this);
  }

  ReturnShipmentCourierBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _logo = $v.logo;
      _name = $v.name;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ReturnShipmentCourier other) {
    _$v = other as _$ReturnShipmentCourier;
  }

  @override
  void update(void Function(ReturnShipmentCourierBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ReturnShipmentCourier build() => _build();

  _$ReturnShipmentCourier _build() {
    final _$result =
        _$v ??
        _$ReturnShipmentCourier._(
          logo: BuiltValueNullFieldError.checkNotNull(
            logo,
            r'ReturnShipmentCourier',
            'logo',
          ),
          name: BuiltValueNullFieldError.checkNotNull(
            name,
            r'ReturnShipmentCourier',
            'name',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
