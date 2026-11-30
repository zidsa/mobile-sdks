// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lookup_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$LookupRequest extends LookupRequest {
  @override
  final BuiltList<String> ids;

  factory _$LookupRequest([void Function(LookupRequestBuilder)? updates]) =>
      (LookupRequestBuilder()..update(updates))._build();

  _$LookupRequest._({required this.ids}) : super._();
  @override
  LookupRequest rebuild(void Function(LookupRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  LookupRequestBuilder toBuilder() => LookupRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is LookupRequest && ids == other.ids;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, ids.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'LookupRequest',
    )..add('ids', ids)).toString();
  }
}

class LookupRequestBuilder
    implements Builder<LookupRequest, LookupRequestBuilder> {
  _$LookupRequest? _$v;

  ListBuilder<String>? _ids;
  ListBuilder<String> get ids => _$this._ids ??= ListBuilder<String>();
  set ids(ListBuilder<String>? ids) => _$this._ids = ids;

  LookupRequestBuilder() {
    LookupRequest._defaults(this);
  }

  LookupRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _ids = $v.ids.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(LookupRequest other) {
    _$v = other as _$LookupRequest;
  }

  @override
  void update(void Function(LookupRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  LookupRequest build() => _build();

  _$LookupRequest _build() {
    _$LookupRequest _$result;
    try {
      _$result = _$v ?? _$LookupRequest._(ids: ids.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'ids';
        ids.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'LookupRequest',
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
