// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rating_detail.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RatingDetail extends RatingDetail {
  @override
  final int count;
  @override
  final num percentage;

  factory _$RatingDetail([void Function(RatingDetailBuilder)? updates]) =>
      (RatingDetailBuilder()..update(updates))._build();

  _$RatingDetail._({required this.count, required this.percentage}) : super._();
  @override
  RatingDetail rebuild(void Function(RatingDetailBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RatingDetailBuilder toBuilder() => RatingDetailBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RatingDetail &&
        count == other.count &&
        percentage == other.percentage;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, count.hashCode);
    _$hash = $jc(_$hash, percentage.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RatingDetail')
          ..add('count', count)
          ..add('percentage', percentage))
        .toString();
  }
}

class RatingDetailBuilder
    implements Builder<RatingDetail, RatingDetailBuilder> {
  _$RatingDetail? _$v;

  int? _count;
  int? get count => _$this._count;
  set count(int? count) => _$this._count = count;

  num? _percentage;
  num? get percentage => _$this._percentage;
  set percentage(num? percentage) => _$this._percentage = percentage;

  RatingDetailBuilder() {
    RatingDetail._defaults(this);
  }

  RatingDetailBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _count = $v.count;
      _percentage = $v.percentage;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RatingDetail other) {
    _$v = other as _$RatingDetail;
  }

  @override
  void update(void Function(RatingDetailBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RatingDetail build() => _build();

  _$RatingDetail _build() {
    final _$result =
        _$v ??
        _$RatingDetail._(
          count: BuiltValueNullFieldError.checkNotNull(
            count,
            r'RatingDetail',
            'count',
          ),
          percentage: BuiltValueNullFieldError.checkNotNull(
            percentage,
            r'RatingDetail',
            'percentage',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
