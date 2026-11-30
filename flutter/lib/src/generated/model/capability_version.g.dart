// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'capability_version.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CapabilityVersion extends CapabilityVersion {
  @override
  final String? version;

  factory _$CapabilityVersion([
    void Function(CapabilityVersionBuilder)? updates,
  ]) => (CapabilityVersionBuilder()..update(updates))._build();

  _$CapabilityVersion._({this.version}) : super._();
  @override
  CapabilityVersion rebuild(void Function(CapabilityVersionBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CapabilityVersionBuilder toBuilder() =>
      CapabilityVersionBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CapabilityVersion && version == other.version;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, version.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'CapabilityVersion',
    )..add('version', version)).toString();
  }
}

class CapabilityVersionBuilder
    implements Builder<CapabilityVersion, CapabilityVersionBuilder> {
  _$CapabilityVersion? _$v;

  String? _version;
  String? get version => _$this._version;
  set version(String? version) => _$this._version = version;

  CapabilityVersionBuilder() {
    CapabilityVersion._defaults(this);
  }

  CapabilityVersionBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _version = $v.version;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CapabilityVersion other) {
    _$v = other as _$CapabilityVersion;
  }

  @override
  void update(void Function(CapabilityVersionBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CapabilityVersion build() => _build();

  _$CapabilityVersion _build() {
    final _$result = _$v ?? _$CapabilityVersion._(version: version);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
