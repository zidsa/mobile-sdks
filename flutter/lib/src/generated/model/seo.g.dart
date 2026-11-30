// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'seo.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SEO extends SEO {
  @override
  final String? description;
  @override
  final bool? hideFromSearchEngines;
  @override
  final String? title;

  factory _$SEO([void Function(SEOBuilder)? updates]) =>
      (SEOBuilder()..update(updates))._build();

  _$SEO._({this.description, this.hideFromSearchEngines, this.title})
    : super._();
  @override
  SEO rebuild(void Function(SEOBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SEOBuilder toBuilder() => SEOBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SEO &&
        description == other.description &&
        hideFromSearchEngines == other.hideFromSearchEngines &&
        title == other.title;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, hideFromSearchEngines.hashCode);
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SEO')
          ..add('description', description)
          ..add('hideFromSearchEngines', hideFromSearchEngines)
          ..add('title', title))
        .toString();
  }
}

class SEOBuilder implements Builder<SEO, SEOBuilder> {
  _$SEO? _$v;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  bool? _hideFromSearchEngines;
  bool? get hideFromSearchEngines => _$this._hideFromSearchEngines;
  set hideFromSearchEngines(bool? hideFromSearchEngines) =>
      _$this._hideFromSearchEngines = hideFromSearchEngines;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  SEOBuilder() {
    SEO._defaults(this);
  }

  SEOBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _description = $v.description;
      _hideFromSearchEngines = $v.hideFromSearchEngines;
      _title = $v.title;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SEO other) {
    _$v = other as _$SEO;
  }

  @override
  void update(void Function(SEOBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SEO build() => _build();

  _$SEO _build() {
    final _$result =
        _$v ??
        _$SEO._(
          description: description,
          hideFromSearchEngines: hideFromSearchEngines,
          title: title,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
