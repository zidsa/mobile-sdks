// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'referral_stats_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ReferralStatsResponse extends ReferralStatsResponse {
  @override
  final String currency;
  @override
  final int pendingReferralsCount;
  @override
  final ReferralRewards rewards;
  @override
  final int successfulReferralsCount;
  @override
  final String totalRevenueAttributed;

  factory _$ReferralStatsResponse([
    void Function(ReferralStatsResponseBuilder)? updates,
  ]) => (ReferralStatsResponseBuilder()..update(updates))._build();

  _$ReferralStatsResponse._({
    required this.currency,
    required this.pendingReferralsCount,
    required this.rewards,
    required this.successfulReferralsCount,
    required this.totalRevenueAttributed,
  }) : super._();
  @override
  ReferralStatsResponse rebuild(
    void Function(ReferralStatsResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ReferralStatsResponseBuilder toBuilder() =>
      ReferralStatsResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ReferralStatsResponse &&
        currency == other.currency &&
        pendingReferralsCount == other.pendingReferralsCount &&
        rewards == other.rewards &&
        successfulReferralsCount == other.successfulReferralsCount &&
        totalRevenueAttributed == other.totalRevenueAttributed;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, currency.hashCode);
    _$hash = $jc(_$hash, pendingReferralsCount.hashCode);
    _$hash = $jc(_$hash, rewards.hashCode);
    _$hash = $jc(_$hash, successfulReferralsCount.hashCode);
    _$hash = $jc(_$hash, totalRevenueAttributed.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ReferralStatsResponse')
          ..add('currency', currency)
          ..add('pendingReferralsCount', pendingReferralsCount)
          ..add('rewards', rewards)
          ..add('successfulReferralsCount', successfulReferralsCount)
          ..add('totalRevenueAttributed', totalRevenueAttributed))
        .toString();
  }
}

class ReferralStatsResponseBuilder
    implements Builder<ReferralStatsResponse, ReferralStatsResponseBuilder> {
  _$ReferralStatsResponse? _$v;

  String? _currency;
  String? get currency => _$this._currency;
  set currency(String? currency) => _$this._currency = currency;

  int? _pendingReferralsCount;
  int? get pendingReferralsCount => _$this._pendingReferralsCount;
  set pendingReferralsCount(int? pendingReferralsCount) =>
      _$this._pendingReferralsCount = pendingReferralsCount;

  ReferralRewardsBuilder? _rewards;
  ReferralRewardsBuilder get rewards =>
      _$this._rewards ??= ReferralRewardsBuilder();
  set rewards(ReferralRewardsBuilder? rewards) => _$this._rewards = rewards;

  int? _successfulReferralsCount;
  int? get successfulReferralsCount => _$this._successfulReferralsCount;
  set successfulReferralsCount(int? successfulReferralsCount) =>
      _$this._successfulReferralsCount = successfulReferralsCount;

  String? _totalRevenueAttributed;
  String? get totalRevenueAttributed => _$this._totalRevenueAttributed;
  set totalRevenueAttributed(String? totalRevenueAttributed) =>
      _$this._totalRevenueAttributed = totalRevenueAttributed;

  ReferralStatsResponseBuilder() {
    ReferralStatsResponse._defaults(this);
  }

  ReferralStatsResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _currency = $v.currency;
      _pendingReferralsCount = $v.pendingReferralsCount;
      _rewards = $v.rewards.toBuilder();
      _successfulReferralsCount = $v.successfulReferralsCount;
      _totalRevenueAttributed = $v.totalRevenueAttributed;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ReferralStatsResponse other) {
    _$v = other as _$ReferralStatsResponse;
  }

  @override
  void update(void Function(ReferralStatsResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ReferralStatsResponse build() => _build();

  _$ReferralStatsResponse _build() {
    _$ReferralStatsResponse _$result;
    try {
      _$result =
          _$v ??
          _$ReferralStatsResponse._(
            currency: BuiltValueNullFieldError.checkNotNull(
              currency,
              r'ReferralStatsResponse',
              'currency',
            ),
            pendingReferralsCount: BuiltValueNullFieldError.checkNotNull(
              pendingReferralsCount,
              r'ReferralStatsResponse',
              'pendingReferralsCount',
            ),
            rewards: rewards.build(),
            successfulReferralsCount: BuiltValueNullFieldError.checkNotNull(
              successfulReferralsCount,
              r'ReferralStatsResponse',
              'successfulReferralsCount',
            ),
            totalRevenueAttributed: BuiltValueNullFieldError.checkNotNull(
              totalRevenueAttributed,
              r'ReferralStatsResponse',
              'totalRevenueAttributed',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'rewards';
        rewards.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ReferralStatsResponse',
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
