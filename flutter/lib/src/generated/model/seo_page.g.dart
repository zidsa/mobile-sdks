// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'seo_page.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SeoPage extends SeoPage {
  @override
  final String? description;
  @override
  final String? title;

  factory _$SeoPage([void Function(SeoPageBuilder)? updates]) =>
      (SeoPageBuilder()..update(updates))._build();

  _$SeoPage._({this.description, this.title}) : super._();
  @override
  SeoPage rebuild(void Function(SeoPageBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SeoPageBuilder toBuilder() => SeoPageBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SeoPage &&
        description == other.description &&
        title == other.title;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SeoPage')
          ..add('description', description)
          ..add('title', title))
        .toString();
  }
}

class SeoPageBuilder implements Builder<SeoPage, SeoPageBuilder> {
  _$SeoPage? _$v;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  SeoPageBuilder() {
    SeoPage._defaults(this);
  }

  SeoPageBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _description = $v.description;
      _title = $v.title;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SeoPage other) {
    _$v = other as _$SeoPage;
  }

  @override
  void update(void Function(SeoPageBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SeoPage build() => _build();

  _$SeoPage _build() {
    final _$result = _$v ?? _$SeoPage._(description: description, title: title);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
