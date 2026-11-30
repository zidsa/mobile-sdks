// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'return_shipment.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ReturnShipment extends ReturnShipment {
  @override
  final ReturnShipmentCourier courier;
  @override
  final ReturnShipmentStatus? status;
  @override
  final String trackingNumber;
  @override
  final String trackingUrl;

  factory _$ReturnShipment([void Function(ReturnShipmentBuilder)? updates]) =>
      (ReturnShipmentBuilder()..update(updates))._build();

  _$ReturnShipment._({
    required this.courier,
    this.status,
    required this.trackingNumber,
    required this.trackingUrl,
  }) : super._();
  @override
  ReturnShipment rebuild(void Function(ReturnShipmentBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ReturnShipmentBuilder toBuilder() => ReturnShipmentBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ReturnShipment &&
        courier == other.courier &&
        status == other.status &&
        trackingNumber == other.trackingNumber &&
        trackingUrl == other.trackingUrl;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, courier.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, trackingNumber.hashCode);
    _$hash = $jc(_$hash, trackingUrl.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ReturnShipment')
          ..add('courier', courier)
          ..add('status', status)
          ..add('trackingNumber', trackingNumber)
          ..add('trackingUrl', trackingUrl))
        .toString();
  }
}

class ReturnShipmentBuilder
    implements Builder<ReturnShipment, ReturnShipmentBuilder> {
  _$ReturnShipment? _$v;

  ReturnShipmentCourierBuilder? _courier;
  ReturnShipmentCourierBuilder get courier =>
      _$this._courier ??= ReturnShipmentCourierBuilder();
  set courier(ReturnShipmentCourierBuilder? courier) =>
      _$this._courier = courier;

  ReturnShipmentStatusBuilder? _status;
  ReturnShipmentStatusBuilder get status =>
      _$this._status ??= ReturnShipmentStatusBuilder();
  set status(ReturnShipmentStatusBuilder? status) => _$this._status = status;

  String? _trackingNumber;
  String? get trackingNumber => _$this._trackingNumber;
  set trackingNumber(String? trackingNumber) =>
      _$this._trackingNumber = trackingNumber;

  String? _trackingUrl;
  String? get trackingUrl => _$this._trackingUrl;
  set trackingUrl(String? trackingUrl) => _$this._trackingUrl = trackingUrl;

  ReturnShipmentBuilder() {
    ReturnShipment._defaults(this);
  }

  ReturnShipmentBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _courier = $v.courier.toBuilder();
      _status = $v.status?.toBuilder();
      _trackingNumber = $v.trackingNumber;
      _trackingUrl = $v.trackingUrl;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ReturnShipment other) {
    _$v = other as _$ReturnShipment;
  }

  @override
  void update(void Function(ReturnShipmentBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ReturnShipment build() => _build();

  _$ReturnShipment _build() {
    _$ReturnShipment _$result;
    try {
      _$result =
          _$v ??
          _$ReturnShipment._(
            courier: courier.build(),
            status: _status?.build(),
            trackingNumber: BuiltValueNullFieldError.checkNotNull(
              trackingNumber,
              r'ReturnShipment',
              'trackingNumber',
            ),
            trackingUrl: BuiltValueNullFieldError.checkNotNull(
              trackingUrl,
              r'ReturnShipment',
              'trackingUrl',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'courier';
        courier.build();
        _$failedField = 'status';
        _status?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ReturnShipment',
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
