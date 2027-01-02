// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lead_form_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$LeadFormResponse extends LeadFormResponse {
  @override
  final bool success;

  factory _$LeadFormResponse([
    void Function(LeadFormResponseBuilder)? updates,
  ]) => (LeadFormResponseBuilder()..update(updates))._build();

  _$LeadFormResponse._({required this.success}) : super._();
  @override
  LeadFormResponse rebuild(void Function(LeadFormResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  LeadFormResponseBuilder toBuilder() =>
      LeadFormResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is LeadFormResponse && success == other.success;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, success.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'LeadFormResponse',
    )..add('success', success)).toString();
  }
}

class LeadFormResponseBuilder
    implements Builder<LeadFormResponse, LeadFormResponseBuilder> {
  _$LeadFormResponse? _$v;

  bool? _success;
  bool? get success => _$this._success;
  set success(bool? success) => _$this._success = success;

  LeadFormResponseBuilder() {
    LeadFormResponse._defaults(this);
  }

  LeadFormResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _success = $v.success;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(LeadFormResponse other) {
    _$v = other as _$LeadFormResponse;
  }

  @override
  void update(void Function(LeadFormResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  LeadFormResponse build() => _build();

  _$LeadFormResponse _build() {
    final _$result =
        _$v ??
        _$LeadFormResponse._(
          success: BuiltValueNullFieldError.checkNotNull(
            success,
            r'LeadFormResponse',
            'success',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
