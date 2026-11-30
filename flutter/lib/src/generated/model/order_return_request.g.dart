// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_return_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$OrderReturnRequest extends OrderReturnRequest {
  @override
  final DateTime createdAt;
  @override
  final int id;
  @override
  final int productsCount;
  @override
  final ReturnRequestStatus status;

  factory _$OrderReturnRequest([
    void Function(OrderReturnRequestBuilder)? updates,
  ]) => (OrderReturnRequestBuilder()..update(updates))._build();

  _$OrderReturnRequest._({
    required this.createdAt,
    required this.id,
    required this.productsCount,
    required this.status,
  }) : super._();
  @override
  OrderReturnRequest rebuild(
    void Function(OrderReturnRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  OrderReturnRequestBuilder toBuilder() =>
      OrderReturnRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is OrderReturnRequest &&
        createdAt == other.createdAt &&
        id == other.id &&
        productsCount == other.productsCount &&
        status == other.status;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, productsCount.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'OrderReturnRequest')
          ..add('createdAt', createdAt)
          ..add('id', id)
          ..add('productsCount', productsCount)
          ..add('status', status))
        .toString();
  }
}

class OrderReturnRequestBuilder
    implements Builder<OrderReturnRequest, OrderReturnRequestBuilder> {
  _$OrderReturnRequest? _$v;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  int? _productsCount;
  int? get productsCount => _$this._productsCount;
  set productsCount(int? productsCount) =>
      _$this._productsCount = productsCount;

  ReturnRequestStatusBuilder? _status;
  ReturnRequestStatusBuilder get status =>
      _$this._status ??= ReturnRequestStatusBuilder();
  set status(ReturnRequestStatusBuilder? status) => _$this._status = status;

  OrderReturnRequestBuilder() {
    OrderReturnRequest._defaults(this);
  }

  OrderReturnRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _createdAt = $v.createdAt;
      _id = $v.id;
      _productsCount = $v.productsCount;
      _status = $v.status.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(OrderReturnRequest other) {
    _$v = other as _$OrderReturnRequest;
  }

  @override
  void update(void Function(OrderReturnRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  OrderReturnRequest build() => _build();

  _$OrderReturnRequest _build() {
    _$OrderReturnRequest _$result;
    try {
      _$result =
          _$v ??
          _$OrderReturnRequest._(
            createdAt: BuiltValueNullFieldError.checkNotNull(
              createdAt,
              r'OrderReturnRequest',
              'createdAt',
            ),
            id: BuiltValueNullFieldError.checkNotNull(
              id,
              r'OrderReturnRequest',
              'id',
            ),
            productsCount: BuiltValueNullFieldError.checkNotNull(
              productsCount,
              r'OrderReturnRequest',
              'productsCount',
            ),
            status: status.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'status';
        status.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'OrderReturnRequest',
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
