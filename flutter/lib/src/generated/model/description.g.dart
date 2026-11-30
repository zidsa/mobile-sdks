// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'description.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Description extends Description {
  @override
  final String? html;
  @override
  final String? plain;

  factory _$Description([void Function(DescriptionBuilder)? updates]) =>
      (DescriptionBuilder()..update(updates))._build();

  _$Description._({this.html, this.plain}) : super._();
  @override
  Description rebuild(void Function(DescriptionBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  DescriptionBuilder toBuilder() => DescriptionBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Description && html == other.html && plain == other.plain;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, html.hashCode);
    _$hash = $jc(_$hash, plain.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Description')
          ..add('html', html)
          ..add('plain', plain))
        .toString();
  }
}

class DescriptionBuilder implements Builder<Description, DescriptionBuilder> {
  _$Description? _$v;

  String? _html;
  String? get html => _$this._html;
  set html(String? html) => _$this._html = html;

  String? _plain;
  String? get plain => _$this._plain;
  set plain(String? plain) => _$this._plain = plain;

  DescriptionBuilder() {
    Description._defaults(this);
  }

  DescriptionBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _html = $v.html;
      _plain = $v.plain;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Description other) {
    _$v = other as _$Description;
  }

  @override
  void update(void Function(DescriptionBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Description build() => _build();

  _$Description _build() {
    final _$result = _$v ?? _$Description._(html: html, plain: plain);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
