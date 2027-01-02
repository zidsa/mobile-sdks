// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'theme.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Theme extends Theme {
  @override
  final String? customCss;
  @override
  final String? customJs;
  @override
  final String id;
  @override
  final bool? isDevStore;
  @override
  final String namespace;
  @override
  final String? themeId;
  @override
  final String themeVersionId;
  @override
  final String? type;
  @override
  final String version;

  factory _$Theme([void Function(ThemeBuilder)? updates]) =>
      (ThemeBuilder()..update(updates))._build();

  _$Theme._({
    this.customCss,
    this.customJs,
    required this.id,
    this.isDevStore,
    required this.namespace,
    this.themeId,
    required this.themeVersionId,
    this.type,
    required this.version,
  }) : super._();
  @override
  Theme rebuild(void Function(ThemeBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ThemeBuilder toBuilder() => ThemeBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Theme &&
        customCss == other.customCss &&
        customJs == other.customJs &&
        id == other.id &&
        isDevStore == other.isDevStore &&
        namespace == other.namespace &&
        themeId == other.themeId &&
        themeVersionId == other.themeVersionId &&
        type == other.type &&
        version == other.version;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, customCss.hashCode);
    _$hash = $jc(_$hash, customJs.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, isDevStore.hashCode);
    _$hash = $jc(_$hash, namespace.hashCode);
    _$hash = $jc(_$hash, themeId.hashCode);
    _$hash = $jc(_$hash, themeVersionId.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, version.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Theme')
          ..add('customCss', customCss)
          ..add('customJs', customJs)
          ..add('id', id)
          ..add('isDevStore', isDevStore)
          ..add('namespace', namespace)
          ..add('themeId', themeId)
          ..add('themeVersionId', themeVersionId)
          ..add('type', type)
          ..add('version', version))
        .toString();
  }
}

class ThemeBuilder implements Builder<Theme, ThemeBuilder> {
  _$Theme? _$v;

  String? _customCss;
  String? get customCss => _$this._customCss;
  set customCss(String? customCss) => _$this._customCss = customCss;

  String? _customJs;
  String? get customJs => _$this._customJs;
  set customJs(String? customJs) => _$this._customJs = customJs;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  bool? _isDevStore;
  bool? get isDevStore => _$this._isDevStore;
  set isDevStore(bool? isDevStore) => _$this._isDevStore = isDevStore;

  String? _namespace;
  String? get namespace => _$this._namespace;
  set namespace(String? namespace) => _$this._namespace = namespace;

  String? _themeId;
  String? get themeId => _$this._themeId;
  set themeId(String? themeId) => _$this._themeId = themeId;

  String? _themeVersionId;
  String? get themeVersionId => _$this._themeVersionId;
  set themeVersionId(String? themeVersionId) =>
      _$this._themeVersionId = themeVersionId;

  String? _type;
  String? get type => _$this._type;
  set type(String? type) => _$this._type = type;

  String? _version;
  String? get version => _$this._version;
  set version(String? version) => _$this._version = version;

  ThemeBuilder() {
    Theme._defaults(this);
  }

  ThemeBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _customCss = $v.customCss;
      _customJs = $v.customJs;
      _id = $v.id;
      _isDevStore = $v.isDevStore;
      _namespace = $v.namespace;
      _themeId = $v.themeId;
      _themeVersionId = $v.themeVersionId;
      _type = $v.type;
      _version = $v.version;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Theme other) {
    _$v = other as _$Theme;
  }

  @override
  void update(void Function(ThemeBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Theme build() => _build();

  _$Theme _build() {
    final _$result =
        _$v ??
        _$Theme._(
          customCss: customCss,
          customJs: customJs,
          id: BuiltValueNullFieldError.checkNotNull(id, r'Theme', 'id'),
          isDevStore: isDevStore,
          namespace: BuiltValueNullFieldError.checkNotNull(
            namespace,
            r'Theme',
            'namespace',
          ),
          themeId: themeId,
          themeVersionId: BuiltValueNullFieldError.checkNotNull(
            themeVersionId,
            r'Theme',
            'themeVersionId',
          ),
          type: type,
          version: BuiltValueNullFieldError.checkNotNull(
            version,
            r'Theme',
            'version',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
