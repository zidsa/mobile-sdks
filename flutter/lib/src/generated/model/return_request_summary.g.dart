// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'return_request_summary.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ReturnRequestSummary extends ReturnRequestSummary {
  @override
  final DateTime createdAt;
  @override
  final int id;
  @override
  final int orderId;
  @override
  final int productsCount;
  @override
  final ReturnRequestStatus status;
  @override
  final num total;
  @override
  final String totalString;
  @override
  final DateTime updatedAt;

  factory _$ReturnRequestSummary([
    void Function(ReturnRequestSummaryBuilder)? updates,
  ]) => (ReturnRequestSummaryBuilder()..update(updates))._build();

  _$ReturnRequestSummary._({
    required this.createdAt,
    required this.id,
    required this.orderId,
    required this.productsCount,
    required this.status,
    required this.total,
    required this.totalString,
    required this.updatedAt,
  }) : super._();
  @override
  ReturnRequestSummary rebuild(
    void Function(ReturnRequestSummaryBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ReturnRequestSummaryBuilder toBuilder() =>
      ReturnRequestSummaryBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ReturnRequestSummary &&
        createdAt == other.createdAt &&
        id == other.id &&
        orderId == other.orderId &&
        productsCount == other.productsCount &&
        status == other.status &&
        total == other.total &&
        totalString == other.totalString &&
        updatedAt == other.updatedAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, orderId.hashCode);
    _$hash = $jc(_$hash, productsCount.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, total.hashCode);
    _$hash = $jc(_$hash, totalString.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ReturnRequestSummary')
          ..add('createdAt', createdAt)
          ..add('id', id)
          ..add('orderId', orderId)
          ..add('productsCount', productsCount)
          ..add('status', status)
          ..add('total', total)
          ..add('totalString', totalString)
          ..add('updatedAt', updatedAt))
        .toString();
  }
}

class ReturnRequestSummaryBuilder
    implements Builder<ReturnRequestSummary, ReturnRequestSummaryBuilder> {
  _$ReturnRequestSummary? _$v;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  int? _orderId;
  int? get orderId => _$this._orderId;
  set orderId(int? orderId) => _$this._orderId = orderId;

  int? _productsCount;
  int? get productsCount => _$this._productsCount;
  set productsCount(int? productsCount) =>
      _$this._productsCount = productsCount;

  ReturnRequestStatusBuilder? _status;
  ReturnRequestStatusBuilder get status =>
      _$this._status ??= ReturnRequestStatusBuilder();
  set status(ReturnRequestStatusBuilder? status) => _$this._status = status;

  num? _total;
  num? get total => _$this._total;
  set total(num? total) => _$this._total = total;

  String? _totalString;
  String? get totalString => _$this._totalString;
  set totalString(String? totalString) => _$this._totalString = totalString;

  DateTime? _updatedAt;
  DateTime? get updatedAt => _$this._updatedAt;
  set updatedAt(DateTime? updatedAt) => _$this._updatedAt = updatedAt;

  ReturnRequestSummaryBuilder() {
    ReturnRequestSummary._defaults(this);
  }

  ReturnRequestSummaryBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _createdAt = $v.createdAt;
      _id = $v.id;
      _orderId = $v.orderId;
      _productsCount = $v.productsCount;
      _status = $v.status.toBuilder();
      _total = $v.total;
      _totalString = $v.totalString;
      _updatedAt = $v.updatedAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ReturnRequestSummary other) {
    _$v = other as _$ReturnRequestSummary;
  }

  @override
  void update(void Function(ReturnRequestSummaryBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ReturnRequestSummary build() => _build();

  _$ReturnRequestSummary _build() {
    _$ReturnRequestSummary _$result;
    try {
      _$result =
          _$v ??
          _$ReturnRequestSummary._(
            createdAt: BuiltValueNullFieldError.checkNotNull(
              createdAt,
              r'ReturnRequestSummary',
              'createdAt',
            ),
            id: BuiltValueNullFieldError.checkNotNull(
              id,
              r'ReturnRequestSummary',
              'id',
            ),
            orderId: BuiltValueNullFieldError.checkNotNull(
              orderId,
              r'ReturnRequestSummary',
              'orderId',
            ),
            productsCount: BuiltValueNullFieldError.checkNotNull(
              productsCount,
              r'ReturnRequestSummary',
              'productsCount',
            ),
            status: status.build(),
            total: BuiltValueNullFieldError.checkNotNull(
              total,
              r'ReturnRequestSummary',
              'total',
            ),
            totalString: BuiltValueNullFieldError.checkNotNull(
              totalString,
              r'ReturnRequestSummary',
              'totalString',
            ),
            updatedAt: BuiltValueNullFieldError.checkNotNull(
              updatedAt,
              r'ReturnRequestSummary',
              'updatedAt',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'status';
        status.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ReturnRequestSummary',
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
