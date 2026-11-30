// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'referee_reward_config.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const RefereeRewardConfigRateTypeEnum
_$refereeRewardConfigRateTypeEnum_percentage =
    const RefereeRewardConfigRateTypeEnum._('percentage');
const RefereeRewardConfigRateTypeEnum _$refereeRewardConfigRateTypeEnum_fixed =
    const RefereeRewardConfigRateTypeEnum._('fixed');

RefereeRewardConfigRateTypeEnum _$refereeRewardConfigRateTypeEnumValueOf(
  String name,
) {
  switch (name) {
    case 'percentage':
      return _$refereeRewardConfigRateTypeEnum_percentage;
    case 'fixed':
      return _$refereeRewardConfigRateTypeEnum_fixed;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<RefereeRewardConfigRateTypeEnum>
_$refereeRewardConfigRateTypeEnumValues =
    BuiltSet<RefereeRewardConfigRateTypeEnum>(
      const <RefereeRewardConfigRateTypeEnum>[
        _$refereeRewardConfigRateTypeEnum_percentage,
        _$refereeRewardConfigRateTypeEnum_fixed,
      ],
    );

const RefereeRewardConfigTypeEnum _$refereeRewardConfigTypeEnum_loyaltyPoints =
    const RefereeRewardConfigTypeEnum._('loyaltyPoints');
const RefereeRewardConfigTypeEnum _$refereeRewardConfigTypeEnum_walletCashback =
    const RefereeRewardConfigTypeEnum._('walletCashback');

RefereeRewardConfigTypeEnum _$refereeRewardConfigTypeEnumValueOf(String name) {
  switch (name) {
    case 'loyaltyPoints':
      return _$refereeRewardConfigTypeEnum_loyaltyPoints;
    case 'walletCashback':
      return _$refereeRewardConfigTypeEnum_walletCashback;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<RefereeRewardConfigTypeEnum>
_$refereeRewardConfigTypeEnumValues =
    BuiltSet<RefereeRewardConfigTypeEnum>(const <RefereeRewardConfigTypeEnum>[
      _$refereeRewardConfigTypeEnum_loyaltyPoints,
      _$refereeRewardConfigTypeEnum_walletCashback,
    ]);

Serializer<RefereeRewardConfigRateTypeEnum>
_$refereeRewardConfigRateTypeEnumSerializer =
    _$RefereeRewardConfigRateTypeEnumSerializer();
Serializer<RefereeRewardConfigTypeEnum>
_$refereeRewardConfigTypeEnumSerializer =
    _$RefereeRewardConfigTypeEnumSerializer();

class _$RefereeRewardConfigRateTypeEnumSerializer
    implements PrimitiveSerializer<RefereeRewardConfigRateTypeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'percentage': 'percentage',
    'fixed': 'fixed',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'percentage': 'percentage',
    'fixed': 'fixed',
  };

  @override
  final Iterable<Type> types = const <Type>[RefereeRewardConfigRateTypeEnum];
  @override
  final String wireName = 'RefereeRewardConfigRateTypeEnum';

  @override
  Object serialize(
    Serializers serializers,
    RefereeRewardConfigRateTypeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  RefereeRewardConfigRateTypeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => RefereeRewardConfigRateTypeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$RefereeRewardConfigTypeEnumSerializer
    implements PrimitiveSerializer<RefereeRewardConfigTypeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'loyaltyPoints': 'loyalty_points',
    'walletCashback': 'wallet_cashback',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'loyalty_points': 'loyaltyPoints',
    'wallet_cashback': 'walletCashback',
  };

  @override
  final Iterable<Type> types = const <Type>[RefereeRewardConfigTypeEnum];
  @override
  final String wireName = 'RefereeRewardConfigTypeEnum';

  @override
  Object serialize(
    Serializers serializers,
    RefereeRewardConfigTypeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  RefereeRewardConfigTypeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => RefereeRewardConfigTypeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$RefereeRewardConfig extends RefereeRewardConfig {
  @override
  final bool? enabled;
  @override
  final String? maxAmount;
  @override
  final LoyaltyPointsConfig? pointsConfig;
  @override
  final String? rate;
  @override
  final RefereeRewardConfigRateTypeEnum? rateType;
  @override
  final RefereeRewardConfigTypeEnum? type;

  factory _$RefereeRewardConfig([
    void Function(RefereeRewardConfigBuilder)? updates,
  ]) => (RefereeRewardConfigBuilder()..update(updates))._build();

  _$RefereeRewardConfig._({
    this.enabled,
    this.maxAmount,
    this.pointsConfig,
    this.rate,
    this.rateType,
    this.type,
  }) : super._();
  @override
  RefereeRewardConfig rebuild(
    void Function(RefereeRewardConfigBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  RefereeRewardConfigBuilder toBuilder() =>
      RefereeRewardConfigBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RefereeRewardConfig &&
        enabled == other.enabled &&
        maxAmount == other.maxAmount &&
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
    _$hash = $jc(_$hash, pointsConfig.hashCode);
    _$hash = $jc(_$hash, rate.hashCode);
    _$hash = $jc(_$hash, rateType.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RefereeRewardConfig')
          ..add('enabled', enabled)
          ..add('maxAmount', maxAmount)
          ..add('pointsConfig', pointsConfig)
          ..add('rate', rate)
          ..add('rateType', rateType)
          ..add('type', type))
        .toString();
  }
}

class RefereeRewardConfigBuilder
    implements Builder<RefereeRewardConfig, RefereeRewardConfigBuilder> {
  _$RefereeRewardConfig? _$v;

  bool? _enabled;
  bool? get enabled => _$this._enabled;
  set enabled(bool? enabled) => _$this._enabled = enabled;

  String? _maxAmount;
  String? get maxAmount => _$this._maxAmount;
  set maxAmount(String? maxAmount) => _$this._maxAmount = maxAmount;

  LoyaltyPointsConfigBuilder? _pointsConfig;
  LoyaltyPointsConfigBuilder get pointsConfig =>
      _$this._pointsConfig ??= LoyaltyPointsConfigBuilder();
  set pointsConfig(LoyaltyPointsConfigBuilder? pointsConfig) =>
      _$this._pointsConfig = pointsConfig;

  String? _rate;
  String? get rate => _$this._rate;
  set rate(String? rate) => _$this._rate = rate;

  RefereeRewardConfigRateTypeEnum? _rateType;
  RefereeRewardConfigRateTypeEnum? get rateType => _$this._rateType;
  set rateType(RefereeRewardConfigRateTypeEnum? rateType) =>
      _$this._rateType = rateType;

  RefereeRewardConfigTypeEnum? _type;
  RefereeRewardConfigTypeEnum? get type => _$this._type;
  set type(RefereeRewardConfigTypeEnum? type) => _$this._type = type;

  RefereeRewardConfigBuilder() {
    RefereeRewardConfig._defaults(this);
  }

  RefereeRewardConfigBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _enabled = $v.enabled;
      _maxAmount = $v.maxAmount;
      _pointsConfig = $v.pointsConfig?.toBuilder();
      _rate = $v.rate;
      _rateType = $v.rateType;
      _type = $v.type;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RefereeRewardConfig other) {
    _$v = other as _$RefereeRewardConfig;
  }

  @override
  void update(void Function(RefereeRewardConfigBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RefereeRewardConfig build() => _build();

  _$RefereeRewardConfig _build() {
    _$RefereeRewardConfig _$result;
    try {
      _$result =
          _$v ??
          _$RefereeRewardConfig._(
            enabled: enabled,
            maxAmount: maxAmount,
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
          r'RefereeRewardConfig',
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
