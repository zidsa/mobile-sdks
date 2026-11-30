// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tracking.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Tracking extends Tracking {
  @override
  final String? number;
  @override
  final String? status;
  @override
  final String? url;

  factory _$Tracking([void Function(TrackingBuilder)? updates]) =>
      (TrackingBuilder()..update(updates))._build();

  _$Tracking._({this.number, this.status, this.url}) : super._();
  @override
  Tracking rebuild(void Function(TrackingBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TrackingBuilder toBuilder() => TrackingBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Tracking &&
        number == other.number &&
        status == other.status &&
        url == other.url;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, number.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, url.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Tracking')
          ..add('number', number)
          ..add('status', status)
          ..add('url', url))
        .toString();
  }
}

class TrackingBuilder implements Builder<Tracking, TrackingBuilder> {
  _$Tracking? _$v;

  String? _number;
  String? get number => _$this._number;
  set number(String? number) => _$this._number = number;

  String? _status;
  String? get status => _$this._status;
  set status(String? status) => _$this._status = status;

  String? _url;
  String? get url => _$this._url;
  set url(String? url) => _$this._url = url;

  TrackingBuilder() {
    Tracking._defaults(this);
  }

  TrackingBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _number = $v.number;
      _status = $v.status;
      _url = $v.url;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Tracking other) {
    _$v = other as _$Tracking;
  }

  @override
  void update(void Function(TrackingBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Tracking build() => _build();

  _$Tracking _build() {
    final _$result =
        _$v ?? _$Tracking._(number: number, status: status, url: url);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
