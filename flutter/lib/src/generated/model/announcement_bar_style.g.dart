// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'announcement_bar_style.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AnnouncementBarStyle extends AnnouncementBarStyle {
  @override
  final String? backgroundColor;
  @override
  final String? foregroundColor;

  factory _$AnnouncementBarStyle([
    void Function(AnnouncementBarStyleBuilder)? updates,
  ]) => (AnnouncementBarStyleBuilder()..update(updates))._build();

  _$AnnouncementBarStyle._({this.backgroundColor, this.foregroundColor})
    : super._();
  @override
  AnnouncementBarStyle rebuild(
    void Function(AnnouncementBarStyleBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  AnnouncementBarStyleBuilder toBuilder() =>
      AnnouncementBarStyleBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AnnouncementBarStyle &&
        backgroundColor == other.backgroundColor &&
        foregroundColor == other.foregroundColor;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, backgroundColor.hashCode);
    _$hash = $jc(_$hash, foregroundColor.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AnnouncementBarStyle')
          ..add('backgroundColor', backgroundColor)
          ..add('foregroundColor', foregroundColor))
        .toString();
  }
}

class AnnouncementBarStyleBuilder
    implements Builder<AnnouncementBarStyle, AnnouncementBarStyleBuilder> {
  _$AnnouncementBarStyle? _$v;

  String? _backgroundColor;
  String? get backgroundColor => _$this._backgroundColor;
  set backgroundColor(String? backgroundColor) =>
      _$this._backgroundColor = backgroundColor;

  String? _foregroundColor;
  String? get foregroundColor => _$this._foregroundColor;
  set foregroundColor(String? foregroundColor) =>
      _$this._foregroundColor = foregroundColor;

  AnnouncementBarStyleBuilder() {
    AnnouncementBarStyle._defaults(this);
  }

  AnnouncementBarStyleBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _backgroundColor = $v.backgroundColor;
      _foregroundColor = $v.foregroundColor;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AnnouncementBarStyle other) {
    _$v = other as _$AnnouncementBarStyle;
  }

  @override
  void update(void Function(AnnouncementBarStyleBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AnnouncementBarStyle build() => _build();

  _$AnnouncementBarStyle _build() {
    final _$result =
        _$v ??
        _$AnnouncementBarStyle._(
          backgroundColor: backgroundColor,
          foregroundColor: foregroundColor,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
