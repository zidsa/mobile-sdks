// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'return_not_returnable_reason.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ReturnNotReturnableReason extends ReturnNotReturnableReason {
  @override
  final String code;
  @override
  final String name;

  factory _$ReturnNotReturnableReason([
    void Function(ReturnNotReturnableReasonBuilder)? updates,
  ]) => (ReturnNotReturnableReasonBuilder()..update(updates))._build();

  _$ReturnNotReturnableReason._({required this.code, required this.name})
    : super._();
  @override
  ReturnNotReturnableReason rebuild(
    void Function(ReturnNotReturnableReasonBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ReturnNotReturnableReasonBuilder toBuilder() =>
      ReturnNotReturnableReasonBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ReturnNotReturnableReason &&
        code == other.code &&
        name == other.name;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ReturnNotReturnableReason')
          ..add('code', code)
          ..add('name', name))
        .toString();
  }
}

class ReturnNotReturnableReasonBuilder
    implements
        Builder<ReturnNotReturnableReason, ReturnNotReturnableReasonBuilder> {
  _$ReturnNotReturnableReason? _$v;

  String? _code;
  String? get code => _$this._code;
  set code(String? code) => _$this._code = code;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  ReturnNotReturnableReasonBuilder() {
    ReturnNotReturnableReason._defaults(this);
  }

  ReturnNotReturnableReasonBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _code = $v.code;
      _name = $v.name;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ReturnNotReturnableReason other) {
    _$v = other as _$ReturnNotReturnableReason;
  }

  @override
  void update(void Function(ReturnNotReturnableReasonBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ReturnNotReturnableReason build() => _build();

  _$ReturnNotReturnableReason _build() {
    final _$result =
        _$v ??
        _$ReturnNotReturnableReason._(
          code: BuiltValueNullFieldError.checkNotNull(
            code,
            r'ReturnNotReturnableReason',
            'code',
          ),
          name: BuiltValueNullFieldError.checkNotNull(
            name,
            r'ReturnNotReturnableReason',
            'name',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
