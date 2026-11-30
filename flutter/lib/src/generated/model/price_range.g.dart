// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'price_range.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PriceRange extends PriceRange {
  @override
  final Price max;
  @override
  final Price min;

  factory _$PriceRange([void Function(PriceRangeBuilder)? updates]) =>
      (PriceRangeBuilder()..update(updates))._build();

  _$PriceRange._({required this.max, required this.min}) : super._();
  @override
  PriceRange rebuild(void Function(PriceRangeBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PriceRangeBuilder toBuilder() => PriceRangeBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PriceRange && max == other.max && min == other.min;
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
    return (newBuiltValueToStringHelper(r'PriceRange')
          ..add('max', max)
          ..add('min', min))
        .toString();
  }
}

class PriceRangeBuilder implements Builder<PriceRange, PriceRangeBuilder> {
  _$PriceRange? _$v;

  PriceBuilder? _max;
  PriceBuilder get max => _$this._max ??= PriceBuilder();
  set max(PriceBuilder? max) => _$this._max = max;

  PriceBuilder? _min;
  PriceBuilder get min => _$this._min ??= PriceBuilder();
  set min(PriceBuilder? min) => _$this._min = min;

  PriceRangeBuilder() {
    PriceRange._defaults(this);
  }

  PriceRangeBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _max = $v.max.toBuilder();
      _min = $v.min.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PriceRange other) {
    _$v = other as _$PriceRange;
  }

  @override
  void update(void Function(PriceRangeBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PriceRange build() => _build();

  _$PriceRange _build() {
    _$PriceRange _$result;
    try {
      _$result = _$v ?? _$PriceRange._(max: max.build(), min: min.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'max';
        max.build();
        _$failedField = 'min';
        min.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'PriceRange',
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
