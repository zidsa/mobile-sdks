// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'storefront_menu.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$StorefrontMenu extends StorefrontMenu {
  @override
  final bool? enabled;
  @override
  final JsonObject? id;
  @override
  final BuiltList<StorefrontMenuItem>? items;
  @override
  final String? label;
  @override
  final String? slug;
  @override
  final String? title;
  @override
  final String? type;

  factory _$StorefrontMenu([void Function(StorefrontMenuBuilder)? updates]) =>
      (StorefrontMenuBuilder()..update(updates))._build();

  _$StorefrontMenu._({
    this.enabled,
    this.id,
    this.items,
    this.label,
    this.slug,
    this.title,
    this.type,
  }) : super._();
  @override
  StorefrontMenu rebuild(void Function(StorefrontMenuBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  StorefrontMenuBuilder toBuilder() => StorefrontMenuBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is StorefrontMenu &&
        enabled == other.enabled &&
        id == other.id &&
        items == other.items &&
        label == other.label &&
        slug == other.slug &&
        title == other.title &&
        type == other.type;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, enabled.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, items.hashCode);
    _$hash = $jc(_$hash, label.hashCode);
    _$hash = $jc(_$hash, slug.hashCode);
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'StorefrontMenu')
          ..add('enabled', enabled)
          ..add('id', id)
          ..add('items', items)
          ..add('label', label)
          ..add('slug', slug)
          ..add('title', title)
          ..add('type', type))
        .toString();
  }
}

class StorefrontMenuBuilder
    implements Builder<StorefrontMenu, StorefrontMenuBuilder> {
  _$StorefrontMenu? _$v;

  bool? _enabled;
  bool? get enabled => _$this._enabled;
  set enabled(bool? enabled) => _$this._enabled = enabled;

  JsonObject? _id;
  JsonObject? get id => _$this._id;
  set id(JsonObject? id) => _$this._id = id;

  ListBuilder<StorefrontMenuItem>? _items;
  ListBuilder<StorefrontMenuItem> get items =>
      _$this._items ??= ListBuilder<StorefrontMenuItem>();
  set items(ListBuilder<StorefrontMenuItem>? items) => _$this._items = items;

  String? _label;
  String? get label => _$this._label;
  set label(String? label) => _$this._label = label;

  String? _slug;
  String? get slug => _$this._slug;
  set slug(String? slug) => _$this._slug = slug;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  String? _type;
  String? get type => _$this._type;
  set type(String? type) => _$this._type = type;

  StorefrontMenuBuilder() {
    StorefrontMenu._defaults(this);
  }

  StorefrontMenuBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _enabled = $v.enabled;
      _id = $v.id;
      _items = $v.items?.toBuilder();
      _label = $v.label;
      _slug = $v.slug;
      _title = $v.title;
      _type = $v.type;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(StorefrontMenu other) {
    _$v = other as _$StorefrontMenu;
  }

  @override
  void update(void Function(StorefrontMenuBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  StorefrontMenu build() => _build();

  _$StorefrontMenu _build() {
    _$StorefrontMenu _$result;
    try {
      _$result =
          _$v ??
          _$StorefrontMenu._(
            enabled: enabled,
            id: id,
            items: _items?.build(),
            label: label,
            slug: slug,
            title: title,
            type: type,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'items';
        _items?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'StorefrontMenu',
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
