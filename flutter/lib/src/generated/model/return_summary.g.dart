// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'return_summary.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ReturnSummary extends ReturnSummary {
  @override
  final ReturnShippingFee? fee;
  @override
  final num total;
  @override
  final String totalString;

  factory _$ReturnSummary([void Function(ReturnSummaryBuilder)? updates]) =>
      (ReturnSummaryBuilder()..update(updates))._build();

  _$ReturnSummary._({this.fee, required this.total, required this.totalString})
    : super._();
  @override
  ReturnSummary rebuild(void Function(ReturnSummaryBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ReturnSummaryBuilder toBuilder() => ReturnSummaryBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ReturnSummary &&
        fee == other.fee &&
        total == other.total &&
        totalString == other.totalString;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, fee.hashCode);
    _$hash = $jc(_$hash, total.hashCode);
    _$hash = $jc(_$hash, totalString.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ReturnSummary')
          ..add('fee', fee)
          ..add('total', total)
          ..add('totalString', totalString))
        .toString();
  }
}

class ReturnSummaryBuilder
    implements Builder<ReturnSummary, ReturnSummaryBuilder> {
  _$ReturnSummary? _$v;

  ReturnShippingFeeBuilder? _fee;
  ReturnShippingFeeBuilder get fee =>
      _$this._fee ??= ReturnShippingFeeBuilder();
  set fee(ReturnShippingFeeBuilder? fee) => _$this._fee = fee;

  num? _total;
  num? get total => _$this._total;
  set total(num? total) => _$this._total = total;

  String? _totalString;
  String? get totalString => _$this._totalString;
  set totalString(String? totalString) => _$this._totalString = totalString;

  ReturnSummaryBuilder() {
    ReturnSummary._defaults(this);
  }

  ReturnSummaryBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _fee = $v.fee?.toBuilder();
      _total = $v.total;
      _totalString = $v.totalString;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ReturnSummary other) {
    _$v = other as _$ReturnSummary;
  }

  @override
  void update(void Function(ReturnSummaryBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ReturnSummary build() => _build();

  _$ReturnSummary _build() {
    _$ReturnSummary _$result;
    try {
      _$result =
          _$v ??
          _$ReturnSummary._(
            fee: _fee?.build(),
            total: BuiltValueNullFieldError.checkNotNull(
              total,
              r'ReturnSummary',
              'total',
            ),
            totalString: BuiltValueNullFieldError.checkNotNull(
              totalString,
              r'ReturnSummary',
              'totalString',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'fee';
        _fee?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ReturnSummary',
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
