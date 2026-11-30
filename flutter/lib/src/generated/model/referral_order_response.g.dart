// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'referral_order_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ReferralOrderResponse extends ReferralOrderResponse {
  @override
  final ReferralOrderReward? refereeReward;
  @override
  final ReferralOrderReferrerReward? referrerReward;

  factory _$ReferralOrderResponse([
    void Function(ReferralOrderResponseBuilder)? updates,
  ]) => (ReferralOrderResponseBuilder()..update(updates))._build();

  _$ReferralOrderResponse._({this.refereeReward, this.referrerReward})
    : super._();
  @override
  ReferralOrderResponse rebuild(
    void Function(ReferralOrderResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ReferralOrderResponseBuilder toBuilder() =>
      ReferralOrderResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ReferralOrderResponse &&
        refereeReward == other.refereeReward &&
        referrerReward == other.referrerReward;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, refereeReward.hashCode);
    _$hash = $jc(_$hash, referrerReward.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ReferralOrderResponse')
          ..add('refereeReward', refereeReward)
          ..add('referrerReward', referrerReward))
        .toString();
  }
}

class ReferralOrderResponseBuilder
    implements Builder<ReferralOrderResponse, ReferralOrderResponseBuilder> {
  _$ReferralOrderResponse? _$v;

  ReferralOrderRewardBuilder? _refereeReward;
  ReferralOrderRewardBuilder get refereeReward =>
      _$this._refereeReward ??= ReferralOrderRewardBuilder();
  set refereeReward(ReferralOrderRewardBuilder? refereeReward) =>
      _$this._refereeReward = refereeReward;

  ReferralOrderReferrerRewardBuilder? _referrerReward;
  ReferralOrderReferrerRewardBuilder get referrerReward =>
      _$this._referrerReward ??= ReferralOrderReferrerRewardBuilder();
  set referrerReward(ReferralOrderReferrerRewardBuilder? referrerReward) =>
      _$this._referrerReward = referrerReward;

  ReferralOrderResponseBuilder() {
    ReferralOrderResponse._defaults(this);
  }

  ReferralOrderResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _refereeReward = $v.refereeReward?.toBuilder();
      _referrerReward = $v.referrerReward?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ReferralOrderResponse other) {
    _$v = other as _$ReferralOrderResponse;
  }

  @override
  void update(void Function(ReferralOrderResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ReferralOrderResponse build() => _build();

  _$ReferralOrderResponse _build() {
    _$ReferralOrderResponse _$result;
    try {
      _$result =
          _$v ??
          _$ReferralOrderResponse._(
            refereeReward: _refereeReward?.build(),
            referrerReward: _referrerReward?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'refereeReward';
        _refereeReward?.build();
        _$failedField = 'referrerReward';
        _referrerReward?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ReferralOrderResponse',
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
