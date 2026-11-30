// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'passkey_register_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PasskeyRegisterRequest extends PasskeyRegisterRequest {
  @override
  final BuiltMap<String, JsonObject?> credential;
  @override
  final String? name;

  factory _$PasskeyRegisterRequest([
    void Function(PasskeyRegisterRequestBuilder)? updates,
  ]) => (PasskeyRegisterRequestBuilder()..update(updates))._build();

  _$PasskeyRegisterRequest._({required this.credential, this.name}) : super._();
  @override
  PasskeyRegisterRequest rebuild(
    void Function(PasskeyRegisterRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  PasskeyRegisterRequestBuilder toBuilder() =>
      PasskeyRegisterRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PasskeyRegisterRequest &&
        credential == other.credential &&
        name == other.name;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, credential.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PasskeyRegisterRequest')
          ..add('credential', credential)
          ..add('name', name))
        .toString();
  }
}

class PasskeyRegisterRequestBuilder
    implements Builder<PasskeyRegisterRequest, PasskeyRegisterRequestBuilder> {
  _$PasskeyRegisterRequest? _$v;

  MapBuilder<String, JsonObject?>? _credential;
  MapBuilder<String, JsonObject?> get credential =>
      _$this._credential ??= MapBuilder<String, JsonObject?>();
  set credential(MapBuilder<String, JsonObject?>? credential) =>
      _$this._credential = credential;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  PasskeyRegisterRequestBuilder() {
    PasskeyRegisterRequest._defaults(this);
  }

  PasskeyRegisterRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _credential = $v.credential.toBuilder();
      _name = $v.name;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PasskeyRegisterRequest other) {
    _$v = other as _$PasskeyRegisterRequest;
  }

  @override
  void update(void Function(PasskeyRegisterRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PasskeyRegisterRequest build() => _build();

  _$PasskeyRegisterRequest _build() {
    _$PasskeyRegisterRequest _$result;
    try {
      _$result =
          _$v ??
          _$PasskeyRegisterRequest._(
            credential: credential.build(),
            name: name,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'credential';
        credential.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'PasskeyRegisterRequest',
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
