// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'body_apply_loyalty_points_cart_loyalty_redemptions_post.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BodyApplyLoyaltyPointsCartLoyaltyRedemptionsPost
    extends BodyApplyLoyaltyPointsCartLoyaltyRedemptionsPost {
  @override
  final BuiltList<String> methodIds;

  factory _$BodyApplyLoyaltyPointsCartLoyaltyRedemptionsPost([
    void Function(BodyApplyLoyaltyPointsCartLoyaltyRedemptionsPostBuilder)?
    updates,
  ]) =>
      (BodyApplyLoyaltyPointsCartLoyaltyRedemptionsPostBuilder()
            ..update(updates))
          ._build();

  _$BodyApplyLoyaltyPointsCartLoyaltyRedemptionsPost._({
    required this.methodIds,
  }) : super._();
  @override
  BodyApplyLoyaltyPointsCartLoyaltyRedemptionsPost rebuild(
    void Function(BodyApplyLoyaltyPointsCartLoyaltyRedemptionsPostBuilder)
    updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  BodyApplyLoyaltyPointsCartLoyaltyRedemptionsPostBuilder toBuilder() =>
      BodyApplyLoyaltyPointsCartLoyaltyRedemptionsPostBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BodyApplyLoyaltyPointsCartLoyaltyRedemptionsPost &&
        methodIds == other.methodIds;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, methodIds.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'BodyApplyLoyaltyPointsCartLoyaltyRedemptionsPost',
    )..add('methodIds', methodIds)).toString();
  }
}

class BodyApplyLoyaltyPointsCartLoyaltyRedemptionsPostBuilder
    implements
        Builder<
          BodyApplyLoyaltyPointsCartLoyaltyRedemptionsPost,
          BodyApplyLoyaltyPointsCartLoyaltyRedemptionsPostBuilder
        > {
  _$BodyApplyLoyaltyPointsCartLoyaltyRedemptionsPost? _$v;

  ListBuilder<String>? _methodIds;
  ListBuilder<String> get methodIds =>
      _$this._methodIds ??= ListBuilder<String>();
  set methodIds(ListBuilder<String>? methodIds) =>
      _$this._methodIds = methodIds;

  BodyApplyLoyaltyPointsCartLoyaltyRedemptionsPostBuilder() {
    BodyApplyLoyaltyPointsCartLoyaltyRedemptionsPost._defaults(this);
  }

  BodyApplyLoyaltyPointsCartLoyaltyRedemptionsPostBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _methodIds = $v.methodIds.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BodyApplyLoyaltyPointsCartLoyaltyRedemptionsPost other) {
    _$v = other as _$BodyApplyLoyaltyPointsCartLoyaltyRedemptionsPost;
  }

  @override
  void update(
    void Function(BodyApplyLoyaltyPointsCartLoyaltyRedemptionsPostBuilder)?
    updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  BodyApplyLoyaltyPointsCartLoyaltyRedemptionsPost build() => _build();

  _$BodyApplyLoyaltyPointsCartLoyaltyRedemptionsPost _build() {
    _$BodyApplyLoyaltyPointsCartLoyaltyRedemptionsPost _$result;
    try {
      _$result =
          _$v ??
          _$BodyApplyLoyaltyPointsCartLoyaltyRedemptionsPost._(
            methodIds: methodIds.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'methodIds';
        methodIds.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'BodyApplyLoyaltyPointsCartLoyaltyRedemptionsPost',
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
