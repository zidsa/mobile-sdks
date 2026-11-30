// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_rating.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ProductRating extends ProductRating {
  @override
  final RatingDetail? n1ratings;
  @override
  final RatingDetail? n2ratings;
  @override
  final RatingDetail? n3ratings;
  @override
  final RatingDetail? n4ratings;
  @override
  final RatingDetail? n5ratings;
  @override
  final num average;
  @override
  final int totalCount;

  factory _$ProductRating([void Function(ProductRatingBuilder)? updates]) =>
      (ProductRatingBuilder()..update(updates))._build();

  _$ProductRating._({
    this.n1ratings,
    this.n2ratings,
    this.n3ratings,
    this.n4ratings,
    this.n5ratings,
    required this.average,
    required this.totalCount,
  }) : super._();
  @override
  ProductRating rebuild(void Function(ProductRatingBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ProductRatingBuilder toBuilder() => ProductRatingBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ProductRating &&
        n1ratings == other.n1ratings &&
        n2ratings == other.n2ratings &&
        n3ratings == other.n3ratings &&
        n4ratings == other.n4ratings &&
        n5ratings == other.n5ratings &&
        average == other.average &&
        totalCount == other.totalCount;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, n1ratings.hashCode);
    _$hash = $jc(_$hash, n2ratings.hashCode);
    _$hash = $jc(_$hash, n3ratings.hashCode);
    _$hash = $jc(_$hash, n4ratings.hashCode);
    _$hash = $jc(_$hash, n5ratings.hashCode);
    _$hash = $jc(_$hash, average.hashCode);
    _$hash = $jc(_$hash, totalCount.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ProductRating')
          ..add('n1ratings', n1ratings)
          ..add('n2ratings', n2ratings)
          ..add('n3ratings', n3ratings)
          ..add('n4ratings', n4ratings)
          ..add('n5ratings', n5ratings)
          ..add('average', average)
          ..add('totalCount', totalCount))
        .toString();
  }
}

class ProductRatingBuilder
    implements Builder<ProductRating, ProductRatingBuilder> {
  _$ProductRating? _$v;

  RatingDetailBuilder? _n1ratings;
  RatingDetailBuilder get n1ratings =>
      _$this._n1ratings ??= RatingDetailBuilder();
  set n1ratings(RatingDetailBuilder? n1ratings) =>
      _$this._n1ratings = n1ratings;

  RatingDetailBuilder? _n2ratings;
  RatingDetailBuilder get n2ratings =>
      _$this._n2ratings ??= RatingDetailBuilder();
  set n2ratings(RatingDetailBuilder? n2ratings) =>
      _$this._n2ratings = n2ratings;

  RatingDetailBuilder? _n3ratings;
  RatingDetailBuilder get n3ratings =>
      _$this._n3ratings ??= RatingDetailBuilder();
  set n3ratings(RatingDetailBuilder? n3ratings) =>
      _$this._n3ratings = n3ratings;

  RatingDetailBuilder? _n4ratings;
  RatingDetailBuilder get n4ratings =>
      _$this._n4ratings ??= RatingDetailBuilder();
  set n4ratings(RatingDetailBuilder? n4ratings) =>
      _$this._n4ratings = n4ratings;

  RatingDetailBuilder? _n5ratings;
  RatingDetailBuilder get n5ratings =>
      _$this._n5ratings ??= RatingDetailBuilder();
  set n5ratings(RatingDetailBuilder? n5ratings) =>
      _$this._n5ratings = n5ratings;

  num? _average;
  num? get average => _$this._average;
  set average(num? average) => _$this._average = average;

  int? _totalCount;
  int? get totalCount => _$this._totalCount;
  set totalCount(int? totalCount) => _$this._totalCount = totalCount;

  ProductRatingBuilder() {
    ProductRating._defaults(this);
  }

  ProductRatingBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _n1ratings = $v.n1ratings?.toBuilder();
      _n2ratings = $v.n2ratings?.toBuilder();
      _n3ratings = $v.n3ratings?.toBuilder();
      _n4ratings = $v.n4ratings?.toBuilder();
      _n5ratings = $v.n5ratings?.toBuilder();
      _average = $v.average;
      _totalCount = $v.totalCount;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ProductRating other) {
    _$v = other as _$ProductRating;
  }

  @override
  void update(void Function(ProductRatingBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ProductRating build() => _build();

  _$ProductRating _build() {
    _$ProductRating _$result;
    try {
      _$result =
          _$v ??
          _$ProductRating._(
            n1ratings: _n1ratings?.build(),
            n2ratings: _n2ratings?.build(),
            n3ratings: _n3ratings?.build(),
            n4ratings: _n4ratings?.build(),
            n5ratings: _n5ratings?.build(),
            average: BuiltValueNullFieldError.checkNotNull(
              average,
              r'ProductRating',
              'average',
            ),
            totalCount: BuiltValueNullFieldError.checkNotNull(
              totalCount,
              r'ProductRating',
              'totalCount',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'n1ratings';
        _n1ratings?.build();
        _$failedField = 'n2ratings';
        _n2ratings?.build();
        _$failedField = 'n3ratings';
        _n3ratings?.build();
        _$failedField = 'n4ratings';
        _n4ratings?.build();
        _$failedField = 'n5ratings';
        _n5ratings?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ProductRating',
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
