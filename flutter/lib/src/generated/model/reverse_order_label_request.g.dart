// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reverse_order_label_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ReverseOrderLabelRequest extends ReverseOrderLabelRequest {
  @override
  final String id;
  @override
  final bool? isPartial;
  @override
  final int orderId;
  @override
  final BuiltList<JsonObject?>? reason;
  @override
  final String reverseTotal;
  @override
  final String storeId;

  factory _$ReverseOrderLabelRequest([
    void Function(ReverseOrderLabelRequestBuilder)? updates,
  ]) => (ReverseOrderLabelRequestBuilder()..update(updates))._build();

  _$ReverseOrderLabelRequest._({
    required this.id,
    this.isPartial,
    required this.orderId,
    this.reason,
    required this.reverseTotal,
    required this.storeId,
  }) : super._();
  @override
  ReverseOrderLabelRequest rebuild(
    void Function(ReverseOrderLabelRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ReverseOrderLabelRequestBuilder toBuilder() =>
      ReverseOrderLabelRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ReverseOrderLabelRequest &&
        id == other.id &&
        isPartial == other.isPartial &&
        orderId == other.orderId &&
        reason == other.reason &&
        reverseTotal == other.reverseTotal &&
        storeId == other.storeId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, isPartial.hashCode);
    _$hash = $jc(_$hash, orderId.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jc(_$hash, reverseTotal.hashCode);
    _$hash = $jc(_$hash, storeId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ReverseOrderLabelRequest')
          ..add('id', id)
          ..add('isPartial', isPartial)
          ..add('orderId', orderId)
          ..add('reason', reason)
          ..add('reverseTotal', reverseTotal)
          ..add('storeId', storeId))
        .toString();
  }
}

class ReverseOrderLabelRequestBuilder
    implements
        Builder<ReverseOrderLabelRequest, ReverseOrderLabelRequestBuilder> {
  _$ReverseOrderLabelRequest? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  bool? _isPartial;
  bool? get isPartial => _$this._isPartial;
  set isPartial(bool? isPartial) => _$this._isPartial = isPartial;

  int? _orderId;
  int? get orderId => _$this._orderId;
  set orderId(int? orderId) => _$this._orderId = orderId;

  ListBuilder<JsonObject?>? _reason;
  ListBuilder<JsonObject?> get reason =>
      _$this._reason ??= ListBuilder<JsonObject?>();
  set reason(ListBuilder<JsonObject?>? reason) => _$this._reason = reason;

  String? _reverseTotal;
  String? get reverseTotal => _$this._reverseTotal;
  set reverseTotal(String? reverseTotal) => _$this._reverseTotal = reverseTotal;

  String? _storeId;
  String? get storeId => _$this._storeId;
  set storeId(String? storeId) => _$this._storeId = storeId;

  ReverseOrderLabelRequestBuilder() {
    ReverseOrderLabelRequest._defaults(this);
  }

  ReverseOrderLabelRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _isPartial = $v.isPartial;
      _orderId = $v.orderId;
      _reason = $v.reason?.toBuilder();
      _reverseTotal = $v.reverseTotal;
      _storeId = $v.storeId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ReverseOrderLabelRequest other) {
    _$v = other as _$ReverseOrderLabelRequest;
  }

  @override
  void update(void Function(ReverseOrderLabelRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ReverseOrderLabelRequest build() => _build();

  _$ReverseOrderLabelRequest _build() {
    _$ReverseOrderLabelRequest _$result;
    try {
      _$result =
          _$v ??
          _$ReverseOrderLabelRequest._(
            id: BuiltValueNullFieldError.checkNotNull(
              id,
              r'ReverseOrderLabelRequest',
              'id',
            ),
            isPartial: isPartial,
            orderId: BuiltValueNullFieldError.checkNotNull(
              orderId,
              r'ReverseOrderLabelRequest',
              'orderId',
            ),
            reason: _reason?.build(),
            reverseTotal: BuiltValueNullFieldError.checkNotNull(
              reverseTotal,
              r'ReverseOrderLabelRequest',
              'reverseTotal',
            ),
            storeId: BuiltValueNullFieldError.checkNotNull(
              storeId,
              r'ReverseOrderLabelRequest',
              'storeId',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'reason';
        _reason?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ReverseOrderLabelRequest',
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
