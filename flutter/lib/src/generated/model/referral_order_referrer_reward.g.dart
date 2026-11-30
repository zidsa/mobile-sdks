// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'referral_order_referrer_reward.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ReferralOrderReferrerReward extends ReferralOrderReferrerReward {
  @override
  final String? displayValue;
  @override
  final bool enabled;
  @override
  final String? type;

  factory _$ReferralOrderReferrerReward([
    void Function(ReferralOrderReferrerRewardBuilder)? updates,
  ]) => (ReferralOrderReferrerRewardBuilder()..update(updates))._build();

  _$ReferralOrderReferrerReward._({
    this.displayValue,
    required this.enabled,
    this.type,
  }) : super._();
  @override
  ReferralOrderReferrerReward rebuild(
    void Function(ReferralOrderReferrerRewardBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ReferralOrderReferrerRewardBuilder toBuilder() =>
      ReferralOrderReferrerRewardBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ReferralOrderReferrerReward &&
        displayValue == other.displayValue &&
        enabled == other.enabled &&
        type == other.type;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, displayValue.hashCode);
    _$hash = $jc(_$hash, enabled.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ReferralOrderReferrerReward')
          ..add('displayValue', displayValue)
          ..add('enabled', enabled)
          ..add('type', type))
        .toString();
  }
}

class ReferralOrderReferrerRewardBuilder
    implements
        Builder<
          ReferralOrderReferrerReward,
          ReferralOrderReferrerRewardBuilder
        > {
  _$ReferralOrderReferrerReward? _$v;

  String? _displayValue;
  String? get displayValue => _$this._displayValue;
  set displayValue(String? displayValue) => _$this._displayValue = displayValue;

  bool? _enabled;
  bool? get enabled => _$this._enabled;
  set enabled(bool? enabled) => _$this._enabled = enabled;

  String? _type;
  String? get type => _$this._type;
  set type(String? type) => _$this._type = type;

  ReferralOrderReferrerRewardBuilder() {
    ReferralOrderReferrerReward._defaults(this);
  }

  ReferralOrderReferrerRewardBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _displayValue = $v.displayValue;
      _enabled = $v.enabled;
      _type = $v.type;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ReferralOrderReferrerReward other) {
    _$v = other as _$ReferralOrderReferrerReward;
  }

  @override
  void update(void Function(ReferralOrderReferrerRewardBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ReferralOrderReferrerReward build() => _build();

  _$ReferralOrderReferrerReward _build() {
    final _$result =
        _$v ??
        _$ReferralOrderReferrerReward._(
          displayValue: displayValue,
          enabled: BuiltValueNullFieldError.checkNotNull(
            enabled,
            r'ReferralOrderReferrerReward',
            'enabled',
          ),
          type: type,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
