// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'purchase_page_timings.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PurchasePageTimings extends PurchasePageTimings {
  @override
  final int? customerFetchedMs;
  @override
  final int? orderFetchedMs;
  @override
  final int? pageStartedMs;
  @override
  final int? pixelStubsReadyMs;
  @override
  final int? pixelsReadyMs;
  @override
  final int? scriptsLoadedMs;

  factory _$PurchasePageTimings([
    void Function(PurchasePageTimingsBuilder)? updates,
  ]) => (PurchasePageTimingsBuilder()..update(updates))._build();

  _$PurchasePageTimings._({
    this.customerFetchedMs,
    this.orderFetchedMs,
    this.pageStartedMs,
    this.pixelStubsReadyMs,
    this.pixelsReadyMs,
    this.scriptsLoadedMs,
  }) : super._();
  @override
  PurchasePageTimings rebuild(
    void Function(PurchasePageTimingsBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  PurchasePageTimingsBuilder toBuilder() =>
      PurchasePageTimingsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PurchasePageTimings &&
        customerFetchedMs == other.customerFetchedMs &&
        orderFetchedMs == other.orderFetchedMs &&
        pageStartedMs == other.pageStartedMs &&
        pixelStubsReadyMs == other.pixelStubsReadyMs &&
        pixelsReadyMs == other.pixelsReadyMs &&
        scriptsLoadedMs == other.scriptsLoadedMs;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, customerFetchedMs.hashCode);
    _$hash = $jc(_$hash, orderFetchedMs.hashCode);
    _$hash = $jc(_$hash, pageStartedMs.hashCode);
    _$hash = $jc(_$hash, pixelStubsReadyMs.hashCode);
    _$hash = $jc(_$hash, pixelsReadyMs.hashCode);
    _$hash = $jc(_$hash, scriptsLoadedMs.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PurchasePageTimings')
          ..add('customerFetchedMs', customerFetchedMs)
          ..add('orderFetchedMs', orderFetchedMs)
          ..add('pageStartedMs', pageStartedMs)
          ..add('pixelStubsReadyMs', pixelStubsReadyMs)
          ..add('pixelsReadyMs', pixelsReadyMs)
          ..add('scriptsLoadedMs', scriptsLoadedMs))
        .toString();
  }
}

class PurchasePageTimingsBuilder
    implements Builder<PurchasePageTimings, PurchasePageTimingsBuilder> {
  _$PurchasePageTimings? _$v;

  int? _customerFetchedMs;
  int? get customerFetchedMs => _$this._customerFetchedMs;
  set customerFetchedMs(int? customerFetchedMs) =>
      _$this._customerFetchedMs = customerFetchedMs;

  int? _orderFetchedMs;
  int? get orderFetchedMs => _$this._orderFetchedMs;
  set orderFetchedMs(int? orderFetchedMs) =>
      _$this._orderFetchedMs = orderFetchedMs;

  int? _pageStartedMs;
  int? get pageStartedMs => _$this._pageStartedMs;
  set pageStartedMs(int? pageStartedMs) =>
      _$this._pageStartedMs = pageStartedMs;

  int? _pixelStubsReadyMs;
  int? get pixelStubsReadyMs => _$this._pixelStubsReadyMs;
  set pixelStubsReadyMs(int? pixelStubsReadyMs) =>
      _$this._pixelStubsReadyMs = pixelStubsReadyMs;

  int? _pixelsReadyMs;
  int? get pixelsReadyMs => _$this._pixelsReadyMs;
  set pixelsReadyMs(int? pixelsReadyMs) =>
      _$this._pixelsReadyMs = pixelsReadyMs;

  int? _scriptsLoadedMs;
  int? get scriptsLoadedMs => _$this._scriptsLoadedMs;
  set scriptsLoadedMs(int? scriptsLoadedMs) =>
      _$this._scriptsLoadedMs = scriptsLoadedMs;

  PurchasePageTimingsBuilder() {
    PurchasePageTimings._defaults(this);
  }

  PurchasePageTimingsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _customerFetchedMs = $v.customerFetchedMs;
      _orderFetchedMs = $v.orderFetchedMs;
      _pageStartedMs = $v.pageStartedMs;
      _pixelStubsReadyMs = $v.pixelStubsReadyMs;
      _pixelsReadyMs = $v.pixelsReadyMs;
      _scriptsLoadedMs = $v.scriptsLoadedMs;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PurchasePageTimings other) {
    _$v = other as _$PurchasePageTimings;
  }

  @override
  void update(void Function(PurchasePageTimingsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PurchasePageTimings build() => _build();

  _$PurchasePageTimings _build() {
    final _$result =
        _$v ??
        _$PurchasePageTimings._(
          customerFetchedMs: customerFetchedMs,
          orderFetchedMs: orderFetchedMs,
          pageStartedMs: pageStartedMs,
          pixelStubsReadyMs: pixelStubsReadyMs,
          pixelsReadyMs: pixelsReadyMs,
          scriptsLoadedMs: scriptsLoadedMs,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
