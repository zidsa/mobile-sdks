// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'referrer_reward_config.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ReferrerRewardConfigRateTypeEnum
_$referrerRewardConfigRateTypeEnum_percentage =
    const ReferrerRewardConfigRateTypeEnum._('percentage');
const ReferrerRewardConfigRateTypeEnum
_$referrerRewardConfigRateTypeEnum_fixed =
    const ReferrerRewardConfigRateTypeEnum._('fixed');

ReferrerRewardConfigRateTypeEnum _$referrerRewardConfigRateTypeEnumValueOf(
  String name,
) {
  switch (name) {
    case 'percentage':
      return _$referrerRewardConfigRateTypeEnum_percentage;
    case 'fixed':
      return _$referrerRewardConfigRateTypeEnum_fixed;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ReferrerRewardConfigRateTypeEnum>
_$referrerRewardConfigRateTypeEnumValues =
    BuiltSet<ReferrerRewardConfigRateTypeEnum>(
      const <ReferrerRewardConfigRateTypeEnum>[
        _$referrerRewardConfigRateTypeEnum_percentage,
        _$referrerRewardConfigRateTypeEnum_fixed,
      ],
    );

const ReferrerRewardConfigTypeEnum
_$referrerRewardConfigTypeEnum_loyaltyPoints =
    const ReferrerRewardConfigTypeEnum._('loyaltyPoints');
const ReferrerRewardConfigTypeEnum
_$referrerRewardConfigTypeEnum_walletCashback =
    const ReferrerRewardConfigTypeEnum._('walletCashback');

ReferrerRewardConfigTypeEnum _$referrerRewardConfigTypeEnumValueOf(
  String name,
) {
  switch (name) {
    case 'loyaltyPoints':
      return _$referrerRewardConfigTypeEnum_loyaltyPoints;
    case 'walletCashback':
      return _$referrerRewardConfigTypeEnum_walletCashback;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ReferrerRewardConfigTypeEnum>
_$referrerRewardConfigTypeEnumValues =
    BuiltSet<ReferrerRewardConfigTypeEnum>(const <ReferrerRewardConfigTypeEnum>[
      _$referrerRewardConfigTypeEnum_loyaltyPoints,
      _$referrerRewardConfigTypeEnum_walletCashback,
    ]);

Serializer<ReferrerRewardConfigRateTypeEnum>
_$referrerRewardConfigRateTypeEnumSerializer =
    _$ReferrerRewardConfigRateTypeEnumSerializer();
Serializer<ReferrerRewardConfigTypeEnum>
_$referrerRewardConfigTypeEnumSerializer =
    _$ReferrerRewardConfigTypeEnumSerializer();

class _$ReferrerRewardConfigRateTypeEnumSerializer
    implements PrimitiveSerializer<ReferrerRewardConfigRateTypeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'percentage': 'percentage',
    'fixed': 'fixed',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'percentage': 'percentage',
    'fixed': 'fixed',
  };

  @override
  final Iterable<Type> types = const <Type>[ReferrerRewardConfigRateTypeEnum];
  @override
  final String wireName = 'ReferrerRewardConfigRateTypeEnum';

  @override
  Object serialize(
    Serializers serializers,
    ReferrerRewardConfigRateTypeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  ReferrerRewardConfigRateTypeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => ReferrerRewardConfigRateTypeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$ReferrerRewardConfigTypeEnumSerializer
    implements PrimitiveSerializer<ReferrerRewardConfigTypeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'loyaltyPoints': 'loyalty_points',
    'walletCashback': 'wallet_cashback',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'loyalty_points': 'loyaltyPoints',
    'wallet_cashback': 'walletCashback',
  };

  @override
  final Iterable<Type> types = const <Type>[ReferrerRewardConfigTypeEnum];
  @override
  final String wireName = 'ReferrerRewardConfigTypeEnum';

  @override
  Object serialize(
    Serializers serializers,
    ReferrerRewardConfigTypeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  ReferrerRewardConfigTypeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => ReferrerRewardConfigTypeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$ReferrerRewardConfig extends ReferrerRewardConfig {
  @override
  final bool? enabled;
  @override
  final String? maxAmount;
  @override
  final int? maxPerReferee;
  @override
  final int? maxTotal;
  @override
  final LoyaltyPointsConfig? pointsConfig;
  @override
  final String? rate;
  @override
  final ReferrerRewardConfigRateTypeEnum? rateType;
  @override
  final ReferrerRewardConfigTypeEnum? type;

  factory _$ReferrerRewardConfig([
    void Function(ReferrerRewardConfigBuilder)? updates,
  ]) => (ReferrerRewardConfigBuilder()..update(updates))._build();

  _$ReferrerRewardConfig._({
    this.enabled,
    this.maxAmount,
    this.maxPerReferee,
    this.maxTotal,
    this.pointsConfig,
    this.rate,
    this.rateType,
    this.type,
  }) : super._();
  @override
  ReferrerRewardConfig rebuild(
    void Function(ReferrerRewardConfigBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ReferrerRewardConfigBuilder toBuilder() =>
      ReferrerRewardConfigBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ReferrerRewardConfig &&
        enabled == other.enabled &&
        maxAmount == other.maxAmount &&
        maxPerReferee == other.maxPerReferee &&
        maxTotal == other.maxTotal &&
        pointsConfig == other.pointsConfig &&
        rate == other.rate &&
        rateType == other.rateType &&
        type == other.type;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, enabled.hashCode);
    _$hash = $jc(_$hash, maxAmount.hashCode);
    _$hash = $jc(_$hash, maxPerReferee.hashCode);
    _$hash = $jc(_$hash, maxTotal.hashCode);
    _$hash = $jc(_$hash, pointsConfig.hashCode);
    _$hash = $jc(_$hash, rate.hashCode);
    _$hash = $jc(_$hash, rateType.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ReferrerRewardConfig')
          ..add('enabled', enabled)
          ..add('maxAmount', maxAmount)
          ..add('maxPerReferee', maxPerReferee)
          ..add('maxTotal', maxTotal)
          ..add('pointsConfig', pointsConfig)
          ..add('rate', rate)
          ..add('rateType', rateType)
          ..add('type', type))
        .toString();
  }
}

class ReferrerRewardConfigBuilder
    implements Builder<ReferrerRewardConfig, ReferrerRewardConfigBuilder> {
  _$ReferrerRewardConfig? _$v;

  bool? _enabled;
  bool? get enabled => _$this._enabled;
  set enabled(bool? enabled) => _$this._enabled = enabled;

  String? _maxAmount;
  String? get maxAmount => _$this._maxAmount;
  set maxAmount(String? maxAmount) => _$this._maxAmount = maxAmount;

  int? _maxPerReferee;
  int? get maxPerReferee => _$this._maxPerReferee;
  set maxPerReferee(int? maxPerReferee) =>
      _$this._maxPerReferee = maxPerReferee;

  int? _maxTotal;
  int? get maxTotal => _$this._maxTotal;
  set maxTotal(int? maxTotal) => _$this._maxTotal = maxTotal;

  LoyaltyPointsConfigBuilder? _pointsConfig;
  LoyaltyPointsConfigBuilder get pointsConfig =>
      _$this._pointsConfig ??= LoyaltyPointsConfigBuilder();
  set pointsConfig(LoyaltyPointsConfigBuilder? pointsConfig) =>
      _$this._pointsConfig = pointsConfig;

  String? _rate;
  String? get rate => _$this._rate;
  set rate(String? rate) => _$this._rate = rate;

  ReferrerRewardConfigRateTypeEnum? _rateType;
  ReferrerRewardConfigRateTypeEnum? get rateType => _$this._rateType;
  set rateType(ReferrerRewardConfigRateTypeEnum? rateType) =>
      _$this._rateType = rateType;

  ReferrerRewardConfigTypeEnum? _type;
  ReferrerRewardConfigTypeEnum? get type => _$this._type;
  set type(ReferrerRewardConfigTypeEnum? type) => _$this._type = type;

  ReferrerRewardConfigBuilder() {
    ReferrerRewardConfig._defaults(this);
  }

  ReferrerRewardConfigBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _enabled = $v.enabled;
      _maxAmount = $v.maxAmount;
      _maxPerReferee = $v.maxPerReferee;
      _maxTotal = $v.maxTotal;
      _pointsConfig = $v.pointsConfig?.toBuilder();
      _rate = $v.rate;
      _rateType = $v.rateType;
      _type = $v.type;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ReferrerRewardConfig other) {
    _$v = other as _$ReferrerRewardConfig;
  }

  @override
  void update(void Function(ReferrerRewardConfigBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ReferrerRewardConfig build() => _build();

  _$ReferrerRewardConfig _build() {
    _$ReferrerRewardConfig _$result;
    try {
      _$result =
          _$v ??
          _$ReferrerRewardConfig._(
            enabled: enabled,
            maxAmount: maxAmount,
            maxPerReferee: maxPerReferee,
            maxTotal: maxTotal,
            pointsConfig: _pointsConfig?.build(),
            rate: rate,
            rateType: rateType,
            type: type,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'pointsConfig';
        _pointsConfig?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ReferrerRewardConfig',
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
