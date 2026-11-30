// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'referral_reward_bucket.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ReferralRewardBucket extends ReferralRewardBucket {
  @override
  final String? loyaltyPoints;
  @override
  final int? points;
  @override
  final String? walletCashback;

  factory _$ReferralRewardBucket([
    void Function(ReferralRewardBucketBuilder)? updates,
  ]) => (ReferralRewardBucketBuilder()..update(updates))._build();

  _$ReferralRewardBucket._({
    this.loyaltyPoints,
    this.points,
    this.walletCashback,
  }) : super._();
  @override
  ReferralRewardBucket rebuild(
    void Function(ReferralRewardBucketBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ReferralRewardBucketBuilder toBuilder() =>
      ReferralRewardBucketBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ReferralRewardBucket &&
        loyaltyPoints == other.loyaltyPoints &&
        points == other.points &&
        walletCashback == other.walletCashback;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, loyaltyPoints.hashCode);
    _$hash = $jc(_$hash, points.hashCode);
    _$hash = $jc(_$hash, walletCashback.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ReferralRewardBucket')
          ..add('loyaltyPoints', loyaltyPoints)
          ..add('points', points)
          ..add('walletCashback', walletCashback))
        .toString();
  }
}

class ReferralRewardBucketBuilder
    implements Builder<ReferralRewardBucket, ReferralRewardBucketBuilder> {
  _$ReferralRewardBucket? _$v;

  String? _loyaltyPoints;
  String? get loyaltyPoints => _$this._loyaltyPoints;
  set loyaltyPoints(String? loyaltyPoints) =>
      _$this._loyaltyPoints = loyaltyPoints;

  int? _points;
  int? get points => _$this._points;
  set points(int? points) => _$this._points = points;

  String? _walletCashback;
  String? get walletCashback => _$this._walletCashback;
  set walletCashback(String? walletCashback) =>
      _$this._walletCashback = walletCashback;

  ReferralRewardBucketBuilder() {
    ReferralRewardBucket._defaults(this);
  }

  ReferralRewardBucketBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _loyaltyPoints = $v.loyaltyPoints;
      _points = $v.points;
      _walletCashback = $v.walletCashback;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ReferralRewardBucket other) {
    _$v = other as _$ReferralRewardBucket;
  }

  @override
  void update(void Function(ReferralRewardBucketBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ReferralRewardBucket build() => _build();

  _$ReferralRewardBucket _build() {
    final _$result =
        _$v ??
        _$ReferralRewardBucket._(
          loyaltyPoints: loyaltyPoints,
          points: points,
          walletCashback: walletCashback,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
