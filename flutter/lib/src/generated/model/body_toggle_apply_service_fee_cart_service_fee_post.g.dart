// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'body_toggle_apply_service_fee_cart_service_fee_post.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BodyToggleApplyServiceFeeCartServiceFeePost
    extends BodyToggleApplyServiceFeeCartServiceFeePost {
  @override
  final bool applyServiceFee;

  factory _$BodyToggleApplyServiceFeeCartServiceFeePost([
    void Function(BodyToggleApplyServiceFeeCartServiceFeePostBuilder)? updates,
  ]) => (BodyToggleApplyServiceFeeCartServiceFeePostBuilder()..update(updates))
      ._build();

  _$BodyToggleApplyServiceFeeCartServiceFeePost._({
    required this.applyServiceFee,
  }) : super._();
  @override
  BodyToggleApplyServiceFeeCartServiceFeePost rebuild(
    void Function(BodyToggleApplyServiceFeeCartServiceFeePostBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  BodyToggleApplyServiceFeeCartServiceFeePostBuilder toBuilder() =>
      BodyToggleApplyServiceFeeCartServiceFeePostBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BodyToggleApplyServiceFeeCartServiceFeePost &&
        applyServiceFee == other.applyServiceFee;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, applyServiceFee.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'BodyToggleApplyServiceFeeCartServiceFeePost',
    )..add('applyServiceFee', applyServiceFee)).toString();
  }
}

class BodyToggleApplyServiceFeeCartServiceFeePostBuilder
    implements
        Builder<
          BodyToggleApplyServiceFeeCartServiceFeePost,
          BodyToggleApplyServiceFeeCartServiceFeePostBuilder
        > {
  _$BodyToggleApplyServiceFeeCartServiceFeePost? _$v;

  bool? _applyServiceFee;
  bool? get applyServiceFee => _$this._applyServiceFee;
  set applyServiceFee(bool? applyServiceFee) =>
      _$this._applyServiceFee = applyServiceFee;

  BodyToggleApplyServiceFeeCartServiceFeePostBuilder() {
    BodyToggleApplyServiceFeeCartServiceFeePost._defaults(this);
  }

  BodyToggleApplyServiceFeeCartServiceFeePostBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _applyServiceFee = $v.applyServiceFee;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BodyToggleApplyServiceFeeCartServiceFeePost other) {
    _$v = other as _$BodyToggleApplyServiceFeeCartServiceFeePost;
  }

  @override
  void update(
    void Function(BodyToggleApplyServiceFeeCartServiceFeePostBuilder)? updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  BodyToggleApplyServiceFeeCartServiceFeePost build() => _build();

  _$BodyToggleApplyServiceFeeCartServiceFeePost _build() {
    final _$result =
        _$v ??
        _$BodyToggleApplyServiceFeeCartServiceFeePost._(
          applyServiceFee: BuiltValueNullFieldError.checkNotNull(
            applyServiceFee,
            r'BodyToggleApplyServiceFeeCartServiceFeePost',
            'applyServiceFee',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
