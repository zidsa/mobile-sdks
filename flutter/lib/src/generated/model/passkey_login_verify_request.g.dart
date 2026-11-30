// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'passkey_login_verify_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PasskeyLoginVerifyRequest extends PasskeyLoginVerifyRequest {
  @override
  final BuiltMap<String, JsonObject?> credential;

  factory _$PasskeyLoginVerifyRequest([
    void Function(PasskeyLoginVerifyRequestBuilder)? updates,
  ]) => (PasskeyLoginVerifyRequestBuilder()..update(updates))._build();

  _$PasskeyLoginVerifyRequest._({required this.credential}) : super._();
  @override
  PasskeyLoginVerifyRequest rebuild(
    void Function(PasskeyLoginVerifyRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  PasskeyLoginVerifyRequestBuilder toBuilder() =>
      PasskeyLoginVerifyRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PasskeyLoginVerifyRequest && credential == other.credential;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, credential.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'PasskeyLoginVerifyRequest',
    )..add('credential', credential)).toString();
  }
}

class PasskeyLoginVerifyRequestBuilder
    implements
        Builder<PasskeyLoginVerifyRequest, PasskeyLoginVerifyRequestBuilder> {
  _$PasskeyLoginVerifyRequest? _$v;

  MapBuilder<String, JsonObject?>? _credential;
  MapBuilder<String, JsonObject?> get credential =>
      _$this._credential ??= MapBuilder<String, JsonObject?>();
  set credential(MapBuilder<String, JsonObject?>? credential) =>
      _$this._credential = credential;

  PasskeyLoginVerifyRequestBuilder() {
    PasskeyLoginVerifyRequest._defaults(this);
  }

  PasskeyLoginVerifyRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _credential = $v.credential.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PasskeyLoginVerifyRequest other) {
    _$v = other as _$PasskeyLoginVerifyRequest;
  }

  @override
  void update(void Function(PasskeyLoginVerifyRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PasskeyLoginVerifyRequest build() => _build();

  _$PasskeyLoginVerifyRequest _build() {
    _$PasskeyLoginVerifyRequest _$result;
    try {
      _$result =
          _$v ?? _$PasskeyLoginVerifyRequest._(credential: credential.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'credential';
        credential.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'PasskeyLoginVerifyRequest',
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
