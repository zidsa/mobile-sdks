// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'referral_program_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ReferralProgramResponse extends ReferralProgramResponse {
  @override
  final bool? firstOrderOnly;
  @override
  final String? minOrderValue;
  @override
  final RefereeDiscountConfig refereeDiscount;
  @override
  final RefereeRewardConfig refereeReward;
  @override
  final ReferrerRewardConfig referrerReward;

  factory _$ReferralProgramResponse([
    void Function(ReferralProgramResponseBuilder)? updates,
  ]) => (ReferralProgramResponseBuilder()..update(updates))._build();

  _$ReferralProgramResponse._({
    this.firstOrderOnly,
    this.minOrderValue,
    required this.refereeDiscount,
    required this.refereeReward,
    required this.referrerReward,
  }) : super._();
  @override
  ReferralProgramResponse rebuild(
    void Function(ReferralProgramResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ReferralProgramResponseBuilder toBuilder() =>
      ReferralProgramResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ReferralProgramResponse &&
        firstOrderOnly == other.firstOrderOnly &&
        minOrderValue == other.minOrderValue &&
        refereeDiscount == other.refereeDiscount &&
        refereeReward == other.refereeReward &&
        referrerReward == other.referrerReward;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, firstOrderOnly.hashCode);
    _$hash = $jc(_$hash, minOrderValue.hashCode);
    _$hash = $jc(_$hash, refereeDiscount.hashCode);
    _$hash = $jc(_$hash, refereeReward.hashCode);
    _$hash = $jc(_$hash, referrerReward.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ReferralProgramResponse')
          ..add('firstOrderOnly', firstOrderOnly)
          ..add('minOrderValue', minOrderValue)
          ..add('refereeDiscount', refereeDiscount)
          ..add('refereeReward', refereeReward)
          ..add('referrerReward', referrerReward))
        .toString();
  }
}

class ReferralProgramResponseBuilder
    implements
        Builder<ReferralProgramResponse, ReferralProgramResponseBuilder> {
  _$ReferralProgramResponse? _$v;

  bool? _firstOrderOnly;
  bool? get firstOrderOnly => _$this._firstOrderOnly;
  set firstOrderOnly(bool? firstOrderOnly) =>
      _$this._firstOrderOnly = firstOrderOnly;

  String? _minOrderValue;
  String? get minOrderValue => _$this._minOrderValue;
  set minOrderValue(String? minOrderValue) =>
      _$this._minOrderValue = minOrderValue;

  RefereeDiscountConfigBuilder? _refereeDiscount;
  RefereeDiscountConfigBuilder get refereeDiscount =>
      _$this._refereeDiscount ??= RefereeDiscountConfigBuilder();
  set refereeDiscount(RefereeDiscountConfigBuilder? refereeDiscount) =>
      _$this._refereeDiscount = refereeDiscount;

  RefereeRewardConfigBuilder? _refereeReward;
  RefereeRewardConfigBuilder get refereeReward =>
      _$this._refereeReward ??= RefereeRewardConfigBuilder();
  set refereeReward(RefereeRewardConfigBuilder? refereeReward) =>
      _$this._refereeReward = refereeReward;

  ReferrerRewardConfigBuilder? _referrerReward;
  ReferrerRewardConfigBuilder get referrerReward =>
      _$this._referrerReward ??= ReferrerRewardConfigBuilder();
  set referrerReward(ReferrerRewardConfigBuilder? referrerReward) =>
      _$this._referrerReward = referrerReward;

  ReferralProgramResponseBuilder() {
    ReferralProgramResponse._defaults(this);
  }

  ReferralProgramResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _firstOrderOnly = $v.firstOrderOnly;
      _minOrderValue = $v.minOrderValue;
      _refereeDiscount = $v.refereeDiscount.toBuilder();
      _refereeReward = $v.refereeReward.toBuilder();
      _referrerReward = $v.referrerReward.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ReferralProgramResponse other) {
    _$v = other as _$ReferralProgramResponse;
  }

  @override
  void update(void Function(ReferralProgramResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ReferralProgramResponse build() => _build();

  _$ReferralProgramResponse _build() {
    _$ReferralProgramResponse _$result;
    try {
      _$result =
          _$v ??
          _$ReferralProgramResponse._(
            firstOrderOnly: firstOrderOnly,
            minOrderValue: minOrderValue,
            refereeDiscount: refereeDiscount.build(),
            refereeReward: refereeReward.build(),
            referrerReward: referrerReward.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'refereeDiscount';
        refereeDiscount.build();
        _$failedField = 'refereeReward';
        refereeReward.build();
        _$failedField = 'referrerReward';
        referrerReward.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ReferralProgramResponse',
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
