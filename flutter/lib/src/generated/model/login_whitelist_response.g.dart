// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_whitelist_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$LoginWhitelistResponse extends LoginWhitelistResponse {
  @override
  final bool whitelisted;

  factory _$LoginWhitelistResponse([
    void Function(LoginWhitelistResponseBuilder)? updates,
  ]) => (LoginWhitelistResponseBuilder()..update(updates))._build();

  _$LoginWhitelistResponse._({required this.whitelisted}) : super._();
  @override
  LoginWhitelistResponse rebuild(
    void Function(LoginWhitelistResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  LoginWhitelistResponseBuilder toBuilder() =>
      LoginWhitelistResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is LoginWhitelistResponse && whitelisted == other.whitelisted;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, whitelisted.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'LoginWhitelistResponse',
    )..add('whitelisted', whitelisted)).toString();
  }
}

class LoginWhitelistResponseBuilder
    implements Builder<LoginWhitelistResponse, LoginWhitelistResponseBuilder> {
  _$LoginWhitelistResponse? _$v;

  bool? _whitelisted;
  bool? get whitelisted => _$this._whitelisted;
  set whitelisted(bool? whitelisted) => _$this._whitelisted = whitelisted;

  LoginWhitelistResponseBuilder() {
    LoginWhitelistResponse._defaults(this);
  }

  LoginWhitelistResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _whitelisted = $v.whitelisted;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(LoginWhitelistResponse other) {
    _$v = other as _$LoginWhitelistResponse;
  }

  @override
  void update(void Function(LoginWhitelistResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  LoginWhitelistResponse build() => _build();

  _$LoginWhitelistResponse _build() {
    final _$result =
        _$v ??
        _$LoginWhitelistResponse._(
          whitelisted: BuiltValueNullFieldError.checkNotNull(
            whitelisted,
            r'LoginWhitelistResponse',
            'whitelisted',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
