// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'checkout_restrictions.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CheckoutRestrictions extends CheckoutRestrictions {
  @override
  final num? maximumAllowedSubtotal;
  @override
  final num? minimumRequiredSubtotal;

  factory _$CheckoutRestrictions([
    void Function(CheckoutRestrictionsBuilder)? updates,
  ]) => (CheckoutRestrictionsBuilder()..update(updates))._build();

  _$CheckoutRestrictions._({
    this.maximumAllowedSubtotal,
    this.minimumRequiredSubtotal,
  }) : super._();
  @override
  CheckoutRestrictions rebuild(
    void Function(CheckoutRestrictionsBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  CheckoutRestrictionsBuilder toBuilder() =>
      CheckoutRestrictionsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CheckoutRestrictions &&
        maximumAllowedSubtotal == other.maximumAllowedSubtotal &&
        minimumRequiredSubtotal == other.minimumRequiredSubtotal;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, maximumAllowedSubtotal.hashCode);
    _$hash = $jc(_$hash, minimumRequiredSubtotal.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CheckoutRestrictions')
          ..add('maximumAllowedSubtotal', maximumAllowedSubtotal)
          ..add('minimumRequiredSubtotal', minimumRequiredSubtotal))
        .toString();
  }
}

class CheckoutRestrictionsBuilder
    implements Builder<CheckoutRestrictions, CheckoutRestrictionsBuilder> {
  _$CheckoutRestrictions? _$v;

  num? _maximumAllowedSubtotal;
  num? get maximumAllowedSubtotal => _$this._maximumAllowedSubtotal;
  set maximumAllowedSubtotal(num? maximumAllowedSubtotal) =>
      _$this._maximumAllowedSubtotal = maximumAllowedSubtotal;

  num? _minimumRequiredSubtotal;
  num? get minimumRequiredSubtotal => _$this._minimumRequiredSubtotal;
  set minimumRequiredSubtotal(num? minimumRequiredSubtotal) =>
      _$this._minimumRequiredSubtotal = minimumRequiredSubtotal;

  CheckoutRestrictionsBuilder() {
    CheckoutRestrictions._defaults(this);
  }

  CheckoutRestrictionsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _maximumAllowedSubtotal = $v.maximumAllowedSubtotal;
      _minimumRequiredSubtotal = $v.minimumRequiredSubtotal;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CheckoutRestrictions other) {
    _$v = other as _$CheckoutRestrictions;
  }

  @override
  void update(void Function(CheckoutRestrictionsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CheckoutRestrictions build() => _build();

  _$CheckoutRestrictions _build() {
    final _$result =
        _$v ??
        _$CheckoutRestrictions._(
          maximumAllowedSubtotal: maximumAllowedSubtotal,
          minimumRequiredSubtotal: minimumRequiredSubtotal,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
