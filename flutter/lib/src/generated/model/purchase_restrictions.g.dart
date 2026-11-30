// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'purchase_restrictions.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PurchaseRestrictions extends PurchaseRestrictions {
  @override
  final DateTime? availabilityPeriodEnd;
  @override
  final DateTime? availabilityPeriodStart;
  @override
  final int? maxQuantityPerCart;
  @override
  final int? minQuantityPerCart;
  @override
  final DateTime? salePricePeriodEnd;
  @override
  final DateTime? salePricePeriodStart;

  factory _$PurchaseRestrictions([
    void Function(PurchaseRestrictionsBuilder)? updates,
  ]) => (PurchaseRestrictionsBuilder()..update(updates))._build();

  _$PurchaseRestrictions._({
    this.availabilityPeriodEnd,
    this.availabilityPeriodStart,
    this.maxQuantityPerCart,
    this.minQuantityPerCart,
    this.salePricePeriodEnd,
    this.salePricePeriodStart,
  }) : super._();
  @override
  PurchaseRestrictions rebuild(
    void Function(PurchaseRestrictionsBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  PurchaseRestrictionsBuilder toBuilder() =>
      PurchaseRestrictionsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PurchaseRestrictions &&
        availabilityPeriodEnd == other.availabilityPeriodEnd &&
        availabilityPeriodStart == other.availabilityPeriodStart &&
        maxQuantityPerCart == other.maxQuantityPerCart &&
        minQuantityPerCart == other.minQuantityPerCart &&
        salePricePeriodEnd == other.salePricePeriodEnd &&
        salePricePeriodStart == other.salePricePeriodStart;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, availabilityPeriodEnd.hashCode);
    _$hash = $jc(_$hash, availabilityPeriodStart.hashCode);
    _$hash = $jc(_$hash, maxQuantityPerCart.hashCode);
    _$hash = $jc(_$hash, minQuantityPerCart.hashCode);
    _$hash = $jc(_$hash, salePricePeriodEnd.hashCode);
    _$hash = $jc(_$hash, salePricePeriodStart.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PurchaseRestrictions')
          ..add('availabilityPeriodEnd', availabilityPeriodEnd)
          ..add('availabilityPeriodStart', availabilityPeriodStart)
          ..add('maxQuantityPerCart', maxQuantityPerCart)
          ..add('minQuantityPerCart', minQuantityPerCart)
          ..add('salePricePeriodEnd', salePricePeriodEnd)
          ..add('salePricePeriodStart', salePricePeriodStart))
        .toString();
  }
}

class PurchaseRestrictionsBuilder
    implements Builder<PurchaseRestrictions, PurchaseRestrictionsBuilder> {
  _$PurchaseRestrictions? _$v;

  DateTime? _availabilityPeriodEnd;
  DateTime? get availabilityPeriodEnd => _$this._availabilityPeriodEnd;
  set availabilityPeriodEnd(DateTime? availabilityPeriodEnd) =>
      _$this._availabilityPeriodEnd = availabilityPeriodEnd;

  DateTime? _availabilityPeriodStart;
  DateTime? get availabilityPeriodStart => _$this._availabilityPeriodStart;
  set availabilityPeriodStart(DateTime? availabilityPeriodStart) =>
      _$this._availabilityPeriodStart = availabilityPeriodStart;

  int? _maxQuantityPerCart;
  int? get maxQuantityPerCart => _$this._maxQuantityPerCart;
  set maxQuantityPerCart(int? maxQuantityPerCart) =>
      _$this._maxQuantityPerCart = maxQuantityPerCart;

  int? _minQuantityPerCart;
  int? get minQuantityPerCart => _$this._minQuantityPerCart;
  set minQuantityPerCart(int? minQuantityPerCart) =>
      _$this._minQuantityPerCart = minQuantityPerCart;

  DateTime? _salePricePeriodEnd;
  DateTime? get salePricePeriodEnd => _$this._salePricePeriodEnd;
  set salePricePeriodEnd(DateTime? salePricePeriodEnd) =>
      _$this._salePricePeriodEnd = salePricePeriodEnd;

  DateTime? _salePricePeriodStart;
  DateTime? get salePricePeriodStart => _$this._salePricePeriodStart;
  set salePricePeriodStart(DateTime? salePricePeriodStart) =>
      _$this._salePricePeriodStart = salePricePeriodStart;

  PurchaseRestrictionsBuilder() {
    PurchaseRestrictions._defaults(this);
  }

  PurchaseRestrictionsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _availabilityPeriodEnd = $v.availabilityPeriodEnd;
      _availabilityPeriodStart = $v.availabilityPeriodStart;
      _maxQuantityPerCart = $v.maxQuantityPerCart;
      _minQuantityPerCart = $v.minQuantityPerCart;
      _salePricePeriodEnd = $v.salePricePeriodEnd;
      _salePricePeriodStart = $v.salePricePeriodStart;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PurchaseRestrictions other) {
    _$v = other as _$PurchaseRestrictions;
  }

  @override
  void update(void Function(PurchaseRestrictionsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PurchaseRestrictions build() => _build();

  _$PurchaseRestrictions _build() {
    final _$result =
        _$v ??
        _$PurchaseRestrictions._(
          availabilityPeriodEnd: availabilityPeriodEnd,
          availabilityPeriodStart: availabilityPeriodStart,
          maxQuantityPerCart: maxQuantityPerCart,
          minQuantityPerCart: minQuantityPerCart,
          salePricePeriodEnd: salePricePeriodEnd,
          salePricePeriodStart: salePricePeriodStart,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
