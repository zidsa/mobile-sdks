// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'apple_pay_initialize_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ApplePayInitializeRequest extends ApplePayInitializeRequest {
  @override
  final bool? requiresShipping;

  factory _$ApplePayInitializeRequest([
    void Function(ApplePayInitializeRequestBuilder)? updates,
  ]) => (ApplePayInitializeRequestBuilder()..update(updates))._build();

  _$ApplePayInitializeRequest._({this.requiresShipping}) : super._();
  @override
  ApplePayInitializeRequest rebuild(
    void Function(ApplePayInitializeRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ApplePayInitializeRequestBuilder toBuilder() =>
      ApplePayInitializeRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ApplePayInitializeRequest &&
        requiresShipping == other.requiresShipping;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, requiresShipping.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'ApplePayInitializeRequest',
    )..add('requiresShipping', requiresShipping)).toString();
  }
}

class ApplePayInitializeRequestBuilder
    implements
        Builder<ApplePayInitializeRequest, ApplePayInitializeRequestBuilder> {
  _$ApplePayInitializeRequest? _$v;

  bool? _requiresShipping;
  bool? get requiresShipping => _$this._requiresShipping;
  set requiresShipping(bool? requiresShipping) =>
      _$this._requiresShipping = requiresShipping;

  ApplePayInitializeRequestBuilder() {
    ApplePayInitializeRequest._defaults(this);
  }

  ApplePayInitializeRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _requiresShipping = $v.requiresShipping;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ApplePayInitializeRequest other) {
    _$v = other as _$ApplePayInitializeRequest;
  }

  @override
  void update(void Function(ApplePayInitializeRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ApplePayInitializeRequest build() => _build();

  _$ApplePayInitializeRequest _build() {
    final _$result =
        _$v ??
        _$ApplePayInitializeRequest._(requiresShipping: requiresShipping);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
