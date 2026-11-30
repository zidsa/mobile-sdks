// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'loyalty_cashback_rule.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$LoyaltyCashbackRule extends LoyaltyCashbackRule {
  @override
  final num amountToSpend;
  @override
  final JsonObject? availableTo;
  @override
  final String externalId;
  @override
  final bool isActive;
  @override
  final num pointsRewarded;
  @override
  final String provider;
  @override
  final JsonObject? storeId;

  factory _$LoyaltyCashbackRule([
    void Function(LoyaltyCashbackRuleBuilder)? updates,
  ]) => (LoyaltyCashbackRuleBuilder()..update(updates))._build();

  _$LoyaltyCashbackRule._({
    required this.amountToSpend,
    this.availableTo,
    required this.externalId,
    required this.isActive,
    required this.pointsRewarded,
    required this.provider,
    this.storeId,
  }) : super._();
  @override
  LoyaltyCashbackRule rebuild(
    void Function(LoyaltyCashbackRuleBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  LoyaltyCashbackRuleBuilder toBuilder() =>
      LoyaltyCashbackRuleBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is LoyaltyCashbackRule &&
        amountToSpend == other.amountToSpend &&
        availableTo == other.availableTo &&
        externalId == other.externalId &&
        isActive == other.isActive &&
        pointsRewarded == other.pointsRewarded &&
        provider == other.provider &&
        storeId == other.storeId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, amountToSpend.hashCode);
    _$hash = $jc(_$hash, availableTo.hashCode);
    _$hash = $jc(_$hash, externalId.hashCode);
    _$hash = $jc(_$hash, isActive.hashCode);
    _$hash = $jc(_$hash, pointsRewarded.hashCode);
    _$hash = $jc(_$hash, provider.hashCode);
    _$hash = $jc(_$hash, storeId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'LoyaltyCashbackRule')
          ..add('amountToSpend', amountToSpend)
          ..add('availableTo', availableTo)
          ..add('externalId', externalId)
          ..add('isActive', isActive)
          ..add('pointsRewarded', pointsRewarded)
          ..add('provider', provider)
          ..add('storeId', storeId))
        .toString();
  }
}

class LoyaltyCashbackRuleBuilder
    implements Builder<LoyaltyCashbackRule, LoyaltyCashbackRuleBuilder> {
  _$LoyaltyCashbackRule? _$v;

  num? _amountToSpend;
  num? get amountToSpend => _$this._amountToSpend;
  set amountToSpend(num? amountToSpend) =>
      _$this._amountToSpend = amountToSpend;

  JsonObject? _availableTo;
  JsonObject? get availableTo => _$this._availableTo;
  set availableTo(JsonObject? availableTo) => _$this._availableTo = availableTo;

  String? _externalId;
  String? get externalId => _$this._externalId;
  set externalId(String? externalId) => _$this._externalId = externalId;

  bool? _isActive;
  bool? get isActive => _$this._isActive;
  set isActive(bool? isActive) => _$this._isActive = isActive;

  num? _pointsRewarded;
  num? get pointsRewarded => _$this._pointsRewarded;
  set pointsRewarded(num? pointsRewarded) =>
      _$this._pointsRewarded = pointsRewarded;

  String? _provider;
  String? get provider => _$this._provider;
  set provider(String? provider) => _$this._provider = provider;

  JsonObject? _storeId;
  JsonObject? get storeId => _$this._storeId;
  set storeId(JsonObject? storeId) => _$this._storeId = storeId;

  LoyaltyCashbackRuleBuilder() {
    LoyaltyCashbackRule._defaults(this);
  }

  LoyaltyCashbackRuleBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _amountToSpend = $v.amountToSpend;
      _availableTo = $v.availableTo;
      _externalId = $v.externalId;
      _isActive = $v.isActive;
      _pointsRewarded = $v.pointsRewarded;
      _provider = $v.provider;
      _storeId = $v.storeId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(LoyaltyCashbackRule other) {
    _$v = other as _$LoyaltyCashbackRule;
  }

  @override
  void update(void Function(LoyaltyCashbackRuleBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  LoyaltyCashbackRule build() => _build();

  _$LoyaltyCashbackRule _build() {
    final _$result =
        _$v ??
        _$LoyaltyCashbackRule._(
          amountToSpend: BuiltValueNullFieldError.checkNotNull(
            amountToSpend,
            r'LoyaltyCashbackRule',
            'amountToSpend',
          ),
          availableTo: availableTo,
          externalId: BuiltValueNullFieldError.checkNotNull(
            externalId,
            r'LoyaltyCashbackRule',
            'externalId',
          ),
          isActive: BuiltValueNullFieldError.checkNotNull(
            isActive,
            r'LoyaltyCashbackRule',
            'isActive',
          ),
          pointsRewarded: BuiltValueNullFieldError.checkNotNull(
            pointsRewarded,
            r'LoyaltyCashbackRule',
            'pointsRewarded',
          ),
          provider: BuiltValueNullFieldError.checkNotNull(
            provider,
            r'LoyaltyCashbackRule',
            'provider',
          ),
          storeId: storeId,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
