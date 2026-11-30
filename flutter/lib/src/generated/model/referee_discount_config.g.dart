// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'referee_discount_config.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const RefereeDiscountConfigRateTypeEnum
_$refereeDiscountConfigRateTypeEnum_percentage =
    const RefereeDiscountConfigRateTypeEnum._('percentage');
const RefereeDiscountConfigRateTypeEnum
_$refereeDiscountConfigRateTypeEnum_fixed =
    const RefereeDiscountConfigRateTypeEnum._('fixed');

RefereeDiscountConfigRateTypeEnum _$refereeDiscountConfigRateTypeEnumValueOf(
  String name,
) {
  switch (name) {
    case 'percentage':
      return _$refereeDiscountConfigRateTypeEnum_percentage;
    case 'fixed':
      return _$refereeDiscountConfigRateTypeEnum_fixed;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<RefereeDiscountConfigRateTypeEnum>
_$refereeDiscountConfigRateTypeEnumValues =
    BuiltSet<RefereeDiscountConfigRateTypeEnum>(
      const <RefereeDiscountConfigRateTypeEnum>[
        _$refereeDiscountConfigRateTypeEnum_percentage,
        _$refereeDiscountConfigRateTypeEnum_fixed,
      ],
    );

Serializer<RefereeDiscountConfigRateTypeEnum>
_$refereeDiscountConfigRateTypeEnumSerializer =
    _$RefereeDiscountConfigRateTypeEnumSerializer();

class _$RefereeDiscountConfigRateTypeEnumSerializer
    implements PrimitiveSerializer<RefereeDiscountConfigRateTypeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'percentage': 'percentage',
    'fixed': 'fixed',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'percentage': 'percentage',
    'fixed': 'fixed',
  };

  @override
  final Iterable<Type> types = const <Type>[RefereeDiscountConfigRateTypeEnum];
  @override
  final String wireName = 'RefereeDiscountConfigRateTypeEnum';

  @override
  Object serialize(
    Serializers serializers,
    RefereeDiscountConfigRateTypeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  RefereeDiscountConfigRateTypeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => RefereeDiscountConfigRateTypeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$RefereeDiscountConfig extends RefereeDiscountConfig {
  @override
  final bool? enabled;
  @override
  final String? maxAmount;
  @override
  final String? rate;
  @override
  final RefereeDiscountConfigRateTypeEnum? rateType;

  factory _$RefereeDiscountConfig([
    void Function(RefereeDiscountConfigBuilder)? updates,
  ]) => (RefereeDiscountConfigBuilder()..update(updates))._build();

  _$RefereeDiscountConfig._({
    this.enabled,
    this.maxAmount,
    this.rate,
    this.rateType,
  }) : super._();
  @override
  RefereeDiscountConfig rebuild(
    void Function(RefereeDiscountConfigBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  RefereeDiscountConfigBuilder toBuilder() =>
      RefereeDiscountConfigBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RefereeDiscountConfig &&
        enabled == other.enabled &&
        maxAmount == other.maxAmount &&
        rate == other.rate &&
        rateType == other.rateType;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, enabled.hashCode);
    _$hash = $jc(_$hash, maxAmount.hashCode);
    _$hash = $jc(_$hash, rate.hashCode);
    _$hash = $jc(_$hash, rateType.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RefereeDiscountConfig')
          ..add('enabled', enabled)
          ..add('maxAmount', maxAmount)
          ..add('rate', rate)
          ..add('rateType', rateType))
        .toString();
  }
}

class RefereeDiscountConfigBuilder
    implements Builder<RefereeDiscountConfig, RefereeDiscountConfigBuilder> {
  _$RefereeDiscountConfig? _$v;

  bool? _enabled;
  bool? get enabled => _$this._enabled;
  set enabled(bool? enabled) => _$this._enabled = enabled;

  String? _maxAmount;
  String? get maxAmount => _$this._maxAmount;
  set maxAmount(String? maxAmount) => _$this._maxAmount = maxAmount;

  String? _rate;
  String? get rate => _$this._rate;
  set rate(String? rate) => _$this._rate = rate;

  RefereeDiscountConfigRateTypeEnum? _rateType;
  RefereeDiscountConfigRateTypeEnum? get rateType => _$this._rateType;
  set rateType(RefereeDiscountConfigRateTypeEnum? rateType) =>
      _$this._rateType = rateType;

  RefereeDiscountConfigBuilder() {
    RefereeDiscountConfig._defaults(this);
  }

  RefereeDiscountConfigBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _enabled = $v.enabled;
      _maxAmount = $v.maxAmount;
      _rate = $v.rate;
      _rateType = $v.rateType;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RefereeDiscountConfig other) {
    _$v = other as _$RefereeDiscountConfig;
  }

  @override
  void update(void Function(RefereeDiscountConfigBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RefereeDiscountConfig build() => _build();

  _$RefereeDiscountConfig _build() {
    final _$result =
        _$v ??
        _$RefereeDiscountConfig._(
          enabled: enabled,
          maxAmount: maxAmount,
          rate: rate,
          rateType: rateType,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
