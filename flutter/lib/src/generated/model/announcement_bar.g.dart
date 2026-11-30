// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'announcement_bar.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AnnouncementBar extends AnnouncementBar {
  @override
  final bool? displayInAllPages;
  @override
  final bool? displayInHomepage;
  @override
  final String? link;
  @override
  final AnnouncementBarStyle? style;
  @override
  final String? text;

  factory _$AnnouncementBar([void Function(AnnouncementBarBuilder)? updates]) =>
      (AnnouncementBarBuilder()..update(updates))._build();

  _$AnnouncementBar._({
    this.displayInAllPages,
    this.displayInHomepage,
    this.link,
    this.style,
    this.text,
  }) : super._();
  @override
  AnnouncementBar rebuild(void Function(AnnouncementBarBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AnnouncementBarBuilder toBuilder() => AnnouncementBarBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AnnouncementBar &&
        displayInAllPages == other.displayInAllPages &&
        displayInHomepage == other.displayInHomepage &&
        link == other.link &&
        style == other.style &&
        text == other.text;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, displayInAllPages.hashCode);
    _$hash = $jc(_$hash, displayInHomepage.hashCode);
    _$hash = $jc(_$hash, link.hashCode);
    _$hash = $jc(_$hash, style.hashCode);
    _$hash = $jc(_$hash, text.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AnnouncementBar')
          ..add('displayInAllPages', displayInAllPages)
          ..add('displayInHomepage', displayInHomepage)
          ..add('link', link)
          ..add('style', style)
          ..add('text', text))
        .toString();
  }
}

class AnnouncementBarBuilder
    implements Builder<AnnouncementBar, AnnouncementBarBuilder> {
  _$AnnouncementBar? _$v;

  bool? _displayInAllPages;
  bool? get displayInAllPages => _$this._displayInAllPages;
  set displayInAllPages(bool? displayInAllPages) =>
      _$this._displayInAllPages = displayInAllPages;

  bool? _displayInHomepage;
  bool? get displayInHomepage => _$this._displayInHomepage;
  set displayInHomepage(bool? displayInHomepage) =>
      _$this._displayInHomepage = displayInHomepage;

  String? _link;
  String? get link => _$this._link;
  set link(String? link) => _$this._link = link;

  AnnouncementBarStyleBuilder? _style;
  AnnouncementBarStyleBuilder get style =>
      _$this._style ??= AnnouncementBarStyleBuilder();
  set style(AnnouncementBarStyleBuilder? style) => _$this._style = style;

  String? _text;
  String? get text => _$this._text;
  set text(String? text) => _$this._text = text;

  AnnouncementBarBuilder() {
    AnnouncementBar._defaults(this);
  }

  AnnouncementBarBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _displayInAllPages = $v.displayInAllPages;
      _displayInHomepage = $v.displayInHomepage;
      _link = $v.link;
      _style = $v.style?.toBuilder();
      _text = $v.text;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AnnouncementBar other) {
    _$v = other as _$AnnouncementBar;
  }

  @override
  void update(void Function(AnnouncementBarBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AnnouncementBar build() => _build();

  _$AnnouncementBar _build() {
    _$AnnouncementBar _$result;
    try {
      _$result =
          _$v ??
          _$AnnouncementBar._(
            displayInAllPages: displayInAllPages,
            displayInHomepage: displayInHomepage,
            link: link,
            style: _style?.build(),
            text: text,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'style';
        _style?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'AnnouncementBar',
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
