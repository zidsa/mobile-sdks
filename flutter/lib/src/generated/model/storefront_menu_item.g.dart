// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'storefront_menu_item.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$StorefrontMenuItem extends StorefrontMenuItem {
  @override
  final JsonObject? id;
  @override
  final bool? isSystemPage;
  @override
  final BuiltList<StorefrontMenuItem>? items;
  @override
  final String? label;
  @override
  final String? slug;
  @override
  final String? url;

  factory _$StorefrontMenuItem([
    void Function(StorefrontMenuItemBuilder)? updates,
  ]) => (StorefrontMenuItemBuilder()..update(updates))._build();

  _$StorefrontMenuItem._({
    this.id,
    this.isSystemPage,
    this.items,
    this.label,
    this.slug,
    this.url,
  }) : super._();
  @override
  StorefrontMenuItem rebuild(
    void Function(StorefrontMenuItemBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  StorefrontMenuItemBuilder toBuilder() =>
      StorefrontMenuItemBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is StorefrontMenuItem &&
        id == other.id &&
        isSystemPage == other.isSystemPage &&
        items == other.items &&
        label == other.label &&
        slug == other.slug &&
        url == other.url;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, isSystemPage.hashCode);
    _$hash = $jc(_$hash, items.hashCode);
    _$hash = $jc(_$hash, label.hashCode);
    _$hash = $jc(_$hash, slug.hashCode);
    _$hash = $jc(_$hash, url.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'StorefrontMenuItem')
          ..add('id', id)
          ..add('isSystemPage', isSystemPage)
          ..add('items', items)
          ..add('label', label)
          ..add('slug', slug)
          ..add('url', url))
        .toString();
  }
}

class StorefrontMenuItemBuilder
    implements Builder<StorefrontMenuItem, StorefrontMenuItemBuilder> {
  _$StorefrontMenuItem? _$v;

  JsonObject? _id;
  JsonObject? get id => _$this._id;
  set id(JsonObject? id) => _$this._id = id;

  bool? _isSystemPage;
  bool? get isSystemPage => _$this._isSystemPage;
  set isSystemPage(bool? isSystemPage) => _$this._isSystemPage = isSystemPage;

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

  String? _url;
  String? get url => _$this._url;
  set url(String? url) => _$this._url = url;

  StorefrontMenuItemBuilder() {
    StorefrontMenuItem._defaults(this);
  }

  StorefrontMenuItemBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _isSystemPage = $v.isSystemPage;
      _items = $v.items?.toBuilder();
      _label = $v.label;
      _slug = $v.slug;
      _url = $v.url;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(StorefrontMenuItem other) {
    _$v = other as _$StorefrontMenuItem;
  }

  @override
  void update(void Function(StorefrontMenuItemBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  StorefrontMenuItem build() => _build();

  _$StorefrontMenuItem _build() {
    _$StorefrontMenuItem _$result;
    try {
      _$result =
          _$v ??
          _$StorefrontMenuItem._(
            id: id,
            isSystemPage: isSystemPage,
            items: _items?.build(),
            label: label,
            slug: slug,
            url: url,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'items';
        _items?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'StorefrontMenuItem',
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
