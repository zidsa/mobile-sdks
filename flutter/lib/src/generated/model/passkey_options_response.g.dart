// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'passkey_options_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PasskeyOptionsResponse extends PasskeyOptionsResponse {
  @override
  final BuiltMap<String, JsonObject?> options;

  factory _$PasskeyOptionsResponse([
    void Function(PasskeyOptionsResponseBuilder)? updates,
  ]) => (PasskeyOptionsResponseBuilder()..update(updates))._build();

  _$PasskeyOptionsResponse._({required this.options}) : super._();
  @override
  PasskeyOptionsResponse rebuild(
    void Function(PasskeyOptionsResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  PasskeyOptionsResponseBuilder toBuilder() =>
      PasskeyOptionsResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PasskeyOptionsResponse && options == other.options;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, options.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'PasskeyOptionsResponse',
    )..add('options', options)).toString();
  }
}

class PasskeyOptionsResponseBuilder
    implements Builder<PasskeyOptionsResponse, PasskeyOptionsResponseBuilder> {
  _$PasskeyOptionsResponse? _$v;

  MapBuilder<String, JsonObject?>? _options;
  MapBuilder<String, JsonObject?> get options =>
      _$this._options ??= MapBuilder<String, JsonObject?>();
  set options(MapBuilder<String, JsonObject?>? options) =>
      _$this._options = options;

  PasskeyOptionsResponseBuilder() {
    PasskeyOptionsResponse._defaults(this);
  }

  PasskeyOptionsResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _options = $v.options.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PasskeyOptionsResponse other) {
    _$v = other as _$PasskeyOptionsResponse;
  }

  @override
  void update(void Function(PasskeyOptionsResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PasskeyOptionsResponse build() => _build();

  _$PasskeyOptionsResponse _build() {
    _$PasskeyOptionsResponse _$result;
    try {
      _$result = _$v ?? _$PasskeyOptionsResponse._(options: options.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'options';
        options.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'PasskeyOptionsResponse',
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
