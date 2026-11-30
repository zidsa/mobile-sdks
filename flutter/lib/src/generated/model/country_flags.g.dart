// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'country_flags.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CountryFlags extends CountryFlags {
  @override
  final bool isSmsEnabled;

  factory _$CountryFlags([void Function(CountryFlagsBuilder)? updates]) =>
      (CountryFlagsBuilder()..update(updates))._build();

  _$CountryFlags._({required this.isSmsEnabled}) : super._();
  @override
  CountryFlags rebuild(void Function(CountryFlagsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CountryFlagsBuilder toBuilder() => CountryFlagsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CountryFlags && isSmsEnabled == other.isSmsEnabled;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, isSmsEnabled.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'CountryFlags',
    )..add('isSmsEnabled', isSmsEnabled)).toString();
  }
}

class CountryFlagsBuilder
    implements Builder<CountryFlags, CountryFlagsBuilder> {
  _$CountryFlags? _$v;

  bool? _isSmsEnabled;
  bool? get isSmsEnabled => _$this._isSmsEnabled;
  set isSmsEnabled(bool? isSmsEnabled) => _$this._isSmsEnabled = isSmsEnabled;

  CountryFlagsBuilder() {
    CountryFlags._defaults(this);
  }

  CountryFlagsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _isSmsEnabled = $v.isSmsEnabled;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CountryFlags other) {
    _$v = other as _$CountryFlags;
  }

  @override
  void update(void Function(CountryFlagsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CountryFlags build() => _build();

  _$CountryFlags _build() {
    final _$result =
        _$v ??
        _$CountryFlags._(
          isSmsEnabled: BuiltValueNullFieldError.checkNotNull(
            isSmsEnabled,
            r'CountryFlags',
            'isSmsEnabled',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
