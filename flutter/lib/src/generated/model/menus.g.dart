// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'menus.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Menus extends Menus {
  @override
  final JsonObject? mainMenu;

  factory _$Menus([void Function(MenusBuilder)? updates]) =>
      (MenusBuilder()..update(updates))._build();

  _$Menus._({this.mainMenu}) : super._();
  @override
  Menus rebuild(void Function(MenusBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  MenusBuilder toBuilder() => MenusBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Menus && mainMenu == other.mainMenu;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, mainMenu.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'Menus',
    )..add('mainMenu', mainMenu)).toString();
  }
}

class MenusBuilder implements Builder<Menus, MenusBuilder> {
  _$Menus? _$v;

  JsonObject? _mainMenu;
  JsonObject? get mainMenu => _$this._mainMenu;
  set mainMenu(JsonObject? mainMenu) => _$this._mainMenu = mainMenu;

  MenusBuilder() {
    Menus._defaults(this);
  }

  MenusBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _mainMenu = $v.mainMenu;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Menus other) {
    _$v = other as _$Menus;
  }

  @override
  void update(void Function(MenusBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Menus build() => _build();

  _$Menus _build() {
    final _$result = _$v ?? _$Menus._(mainMenu: mainMenu);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
