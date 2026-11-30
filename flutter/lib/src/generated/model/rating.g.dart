// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rating.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Rating extends Rating {
  @override
  final int count;
  @override
  final int? scaleMax;
  @override
  final num value;

  factory _$Rating([void Function(RatingBuilder)? updates]) =>
      (RatingBuilder()..update(updates))._build();

  _$Rating._({required this.count, this.scaleMax, required this.value})
    : super._();
  @override
  Rating rebuild(void Function(RatingBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RatingBuilder toBuilder() => RatingBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Rating &&
        count == other.count &&
        scaleMax == other.scaleMax &&
        value == other.value;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, count.hashCode);
    _$hash = $jc(_$hash, scaleMax.hashCode);
    _$hash = $jc(_$hash, value.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Rating')
          ..add('count', count)
          ..add('scaleMax', scaleMax)
          ..add('value', value))
        .toString();
  }
}

class RatingBuilder implements Builder<Rating, RatingBuilder> {
  _$Rating? _$v;

  int? _count;
  int? get count => _$this._count;
  set count(int? count) => _$this._count = count;

  int? _scaleMax;
  int? get scaleMax => _$this._scaleMax;
  set scaleMax(int? scaleMax) => _$this._scaleMax = scaleMax;

  num? _value;
  num? get value => _$this._value;
  set value(num? value) => _$this._value = value;

  RatingBuilder() {
    Rating._defaults(this);
  }

  RatingBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _count = $v.count;
      _scaleMax = $v.scaleMax;
      _value = $v.value;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Rating other) {
    _$v = other as _$Rating;
  }

  @override
  void update(void Function(RatingBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Rating build() => _build();

  _$Rating _build() {
    final _$result =
        _$v ??
        _$Rating._(
          count: BuiltValueNullFieldError.checkNotNull(
            count,
            r'Rating',
            'count',
          ),
          scaleMax: scaleMax,
          value: BuiltValueNullFieldError.checkNotNull(
            value,
            r'Rating',
            'value',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
