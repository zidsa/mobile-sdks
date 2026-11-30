// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'about_us.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AboutUs extends AboutUs {
  @override
  final String? text;
  @override
  final String? title;

  factory _$AboutUs([void Function(AboutUsBuilder)? updates]) =>
      (AboutUsBuilder()..update(updates))._build();

  _$AboutUs._({this.text, this.title}) : super._();
  @override
  AboutUs rebuild(void Function(AboutUsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AboutUsBuilder toBuilder() => AboutUsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AboutUs && text == other.text && title == other.title;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, text.hashCode);
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AboutUs')
          ..add('text', text)
          ..add('title', title))
        .toString();
  }
}

class AboutUsBuilder implements Builder<AboutUs, AboutUsBuilder> {
  _$AboutUs? _$v;

  String? _text;
  String? get text => _$this._text;
  set text(String? text) => _$this._text = text;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  AboutUsBuilder() {
    AboutUs._defaults(this);
  }

  AboutUsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _text = $v.text;
      _title = $v.title;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AboutUs other) {
    _$v = other as _$AboutUs;
  }

  @override
  void update(void Function(AboutUsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AboutUs build() => _build();

  _$AboutUs _build() {
    final _$result = _$v ?? _$AboutUs._(text: text, title: title);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
