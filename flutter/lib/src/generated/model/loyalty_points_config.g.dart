// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'loyalty_points_config.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const LoyaltyPointsConfigModeEnum _$loyaltyPointsConfigModeEnum_inherit =
    const LoyaltyPointsConfigModeEnum._('inherit');
const LoyaltyPointsConfigModeEnum _$loyaltyPointsConfigModeEnum_custom =
    const LoyaltyPointsConfigModeEnum._('custom');

LoyaltyPointsConfigModeEnum _$loyaltyPointsConfigModeEnumValueOf(String name) {
  switch (name) {
    case 'inherit':
      return _$loyaltyPointsConfigModeEnum_inherit;
    case 'custom':
      return _$loyaltyPointsConfigModeEnum_custom;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<LoyaltyPointsConfigModeEnum>
_$loyaltyPointsConfigModeEnumValues = BuiltSet<LoyaltyPointsConfigModeEnum>(
  const <LoyaltyPointsConfigModeEnum>[
    _$loyaltyPointsConfigModeEnum_inherit,
    _$loyaltyPointsConfigModeEnum_custom,
  ],
);

Serializer<LoyaltyPointsConfigModeEnum>
_$loyaltyPointsConfigModeEnumSerializer =
    _$LoyaltyPointsConfigModeEnumSerializer();

class _$LoyaltyPointsConfigModeEnumSerializer
    implements PrimitiveSerializer<LoyaltyPointsConfigModeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'inherit': 'inherit',
    'custom': 'custom',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'inherit': 'inherit',
    'custom': 'custom',
  };

  @override
  final Iterable<Type> types = const <Type>[LoyaltyPointsConfigModeEnum];
  @override
  final String wireName = 'LoyaltyPointsConfigModeEnum';

  @override
  Object serialize(
    Serializers serializers,
    LoyaltyPointsConfigModeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  LoyaltyPointsConfigModeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => LoyaltyPointsConfigModeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$LoyaltyPointsConfig extends LoyaltyPointsConfig {
  @override
  final String? amountToSpend;
  @override
  final LoyaltyPointsConfigModeEnum? mode;
  @override
  final int? pointsRewarded;

  factory _$LoyaltyPointsConfig([
    void Function(LoyaltyPointsConfigBuilder)? updates,
  ]) => (LoyaltyPointsConfigBuilder()..update(updates))._build();

  _$LoyaltyPointsConfig._({this.amountToSpend, this.mode, this.pointsRewarded})
    : super._();
  @override
  LoyaltyPointsConfig rebuild(
    void Function(LoyaltyPointsConfigBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  LoyaltyPointsConfigBuilder toBuilder() =>
      LoyaltyPointsConfigBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is LoyaltyPointsConfig &&
        amountToSpend == other.amountToSpend &&
        mode == other.mode &&
        pointsRewarded == other.pointsRewarded;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, amountToSpend.hashCode);
    _$hash = $jc(_$hash, mode.hashCode);
    _$hash = $jc(_$hash, pointsRewarded.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'LoyaltyPointsConfig')
          ..add('amountToSpend', amountToSpend)
          ..add('mode', mode)
          ..add('pointsRewarded', pointsRewarded))
        .toString();
  }
}

class LoyaltyPointsConfigBuilder
    implements Builder<LoyaltyPointsConfig, LoyaltyPointsConfigBuilder> {
  _$LoyaltyPointsConfig? _$v;

  String? _amountToSpend;
  String? get amountToSpend => _$this._amountToSpend;
  set amountToSpend(String? amountToSpend) =>
      _$this._amountToSpend = amountToSpend;

  LoyaltyPointsConfigModeEnum? _mode;
  LoyaltyPointsConfigModeEnum? get mode => _$this._mode;
  set mode(LoyaltyPointsConfigModeEnum? mode) => _$this._mode = mode;

  int? _pointsRewarded;
  int? get pointsRewarded => _$this._pointsRewarded;
  set pointsRewarded(int? pointsRewarded) =>
      _$this._pointsRewarded = pointsRewarded;

  LoyaltyPointsConfigBuilder() {
    LoyaltyPointsConfig._defaults(this);
  }

  LoyaltyPointsConfigBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _amountToSpend = $v.amountToSpend;
      _mode = $v.mode;
      _pointsRewarded = $v.pointsRewarded;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(LoyaltyPointsConfig other) {
    _$v = other as _$LoyaltyPointsConfig;
  }

  @override
  void update(void Function(LoyaltyPointsConfigBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  LoyaltyPointsConfig build() => _build();

  _$LoyaltyPointsConfig _build() {
    final _$result =
        _$v ??
        _$LoyaltyPointsConfig._(
          amountToSpend: amountToSpend,
          mode: mode,
          pointsRewarded: pointsRewarded,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
