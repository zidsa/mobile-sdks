// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'referral_rewards.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ReferralRewards extends ReferralRewards {
  @override
  final ReferralRewardBucket issued;
  @override
  final ReferralRewardBucket pending;

  factory _$ReferralRewards([void Function(ReferralRewardsBuilder)? updates]) =>
      (ReferralRewardsBuilder()..update(updates))._build();

  _$ReferralRewards._({required this.issued, required this.pending})
    : super._();
  @override
  ReferralRewards rebuild(void Function(ReferralRewardsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ReferralRewardsBuilder toBuilder() => ReferralRewardsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ReferralRewards &&
        issued == other.issued &&
        pending == other.pending;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, issued.hashCode);
    _$hash = $jc(_$hash, pending.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ReferralRewards')
          ..add('issued', issued)
          ..add('pending', pending))
        .toString();
  }
}

class ReferralRewardsBuilder
    implements Builder<ReferralRewards, ReferralRewardsBuilder> {
  _$ReferralRewards? _$v;

  ReferralRewardBucketBuilder? _issued;
  ReferralRewardBucketBuilder get issued =>
      _$this._issued ??= ReferralRewardBucketBuilder();
  set issued(ReferralRewardBucketBuilder? issued) => _$this._issued = issued;

  ReferralRewardBucketBuilder? _pending;
  ReferralRewardBucketBuilder get pending =>
      _$this._pending ??= ReferralRewardBucketBuilder();
  set pending(ReferralRewardBucketBuilder? pending) =>
      _$this._pending = pending;

  ReferralRewardsBuilder() {
    ReferralRewards._defaults(this);
  }

  ReferralRewardsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _issued = $v.issued.toBuilder();
      _pending = $v.pending.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ReferralRewards other) {
    _$v = other as _$ReferralRewards;
  }

  @override
  void update(void Function(ReferralRewardsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ReferralRewards build() => _build();

  _$ReferralRewards _build() {
    _$ReferralRewards _$result;
    try {
      _$result =
          _$v ??
          _$ReferralRewards._(issued: issued.build(), pending: pending.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'issued';
        issued.build();
        _$failedField = 'pending';
        pending.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ReferralRewards',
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
