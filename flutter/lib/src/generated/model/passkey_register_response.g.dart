// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'passkey_register_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PasskeyRegisterResponse extends PasskeyRegisterResponse {
  @override
  final Passkey passkey;

  factory _$PasskeyRegisterResponse([
    void Function(PasskeyRegisterResponseBuilder)? updates,
  ]) => (PasskeyRegisterResponseBuilder()..update(updates))._build();

  _$PasskeyRegisterResponse._({required this.passkey}) : super._();
  @override
  PasskeyRegisterResponse rebuild(
    void Function(PasskeyRegisterResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  PasskeyRegisterResponseBuilder toBuilder() =>
      PasskeyRegisterResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PasskeyRegisterResponse && passkey == other.passkey;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, passkey.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'PasskeyRegisterResponse',
    )..add('passkey', passkey)).toString();
  }
}

class PasskeyRegisterResponseBuilder
    implements
        Builder<PasskeyRegisterResponse, PasskeyRegisterResponseBuilder> {
  _$PasskeyRegisterResponse? _$v;

  PasskeyBuilder? _passkey;
  PasskeyBuilder get passkey => _$this._passkey ??= PasskeyBuilder();
  set passkey(PasskeyBuilder? passkey) => _$this._passkey = passkey;

  PasskeyRegisterResponseBuilder() {
    PasskeyRegisterResponse._defaults(this);
  }

  PasskeyRegisterResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _passkey = $v.passkey.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PasskeyRegisterResponse other) {
    _$v = other as _$PasskeyRegisterResponse;
  }

  @override
  void update(void Function(PasskeyRegisterResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PasskeyRegisterResponse build() => _build();

  _$PasskeyRegisterResponse _build() {
    _$PasskeyRegisterResponse _$result;
    try {
      _$result = _$v ?? _$PasskeyRegisterResponse._(passkey: passkey.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'passkey';
        passkey.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'PasskeyRegisterResponse',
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
