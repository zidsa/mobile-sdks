// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'price_filter.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PriceFilter extends PriceFilter {
  @override
  final int? max;
  @override
  final int? min;

  factory _$PriceFilter([void Function(PriceFilterBuilder)? updates]) =>
      (PriceFilterBuilder()..update(updates))._build();

  _$PriceFilter._({this.max, this.min}) : super._();
  @override
  PriceFilter rebuild(void Function(PriceFilterBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PriceFilterBuilder toBuilder() => PriceFilterBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PriceFilter && max == other.max && min == other.min;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, max.hashCode);
    _$hash = $jc(_$hash, min.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PriceFilter')
          ..add('max', max)
          ..add('min', min))
        .toString();
  }
}

class PriceFilterBuilder implements Builder<PriceFilter, PriceFilterBuilder> {
  _$PriceFilter? _$v;

  int? _max;
  int? get max => _$this._max;
  set max(int? max) => _$this._max = max;

  int? _min;
  int? get min => _$this._min;
  set min(int? min) => _$this._min = min;

  PriceFilterBuilder() {
    PriceFilter._defaults(this);
  }

  PriceFilterBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _max = $v.max;
      _min = $v.min;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PriceFilter other) {
    _$v = other as _$PriceFilter;
  }

  @override
  void update(void Function(PriceFilterBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PriceFilter build() => _build();

  _$PriceFilter _build() {
    final _$result = _$v ?? _$PriceFilter._(max: max, min: min);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
