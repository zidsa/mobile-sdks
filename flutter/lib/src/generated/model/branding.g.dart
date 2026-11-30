// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'branding.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Branding extends Branding {
  @override
  final StoreColors colors;
  @override
  final String? copyrights;
  @override
  final String? cover;
  @override
  final String? description;
  @override
  final String? icon;
  @override
  final String? logo;
  @override
  final String? mobileAppLogo;
  @override
  final SEO? seo;

  factory _$Branding([void Function(BrandingBuilder)? updates]) =>
      (BrandingBuilder()..update(updates))._build();

  _$Branding._({
    required this.colors,
    this.copyrights,
    this.cover,
    this.description,
    this.icon,
    this.logo,
    this.mobileAppLogo,
    this.seo,
  }) : super._();
  @override
  Branding rebuild(void Function(BrandingBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BrandingBuilder toBuilder() => BrandingBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Branding &&
        colors == other.colors &&
        copyrights == other.copyrights &&
        cover == other.cover &&
        description == other.description &&
        icon == other.icon &&
        logo == other.logo &&
        mobileAppLogo == other.mobileAppLogo &&
        seo == other.seo;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, colors.hashCode);
    _$hash = $jc(_$hash, copyrights.hashCode);
    _$hash = $jc(_$hash, cover.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, icon.hashCode);
    _$hash = $jc(_$hash, logo.hashCode);
    _$hash = $jc(_$hash, mobileAppLogo.hashCode);
    _$hash = $jc(_$hash, seo.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Branding')
          ..add('colors', colors)
          ..add('copyrights', copyrights)
          ..add('cover', cover)
          ..add('description', description)
          ..add('icon', icon)
          ..add('logo', logo)
          ..add('mobileAppLogo', mobileAppLogo)
          ..add('seo', seo))
        .toString();
  }
}

class BrandingBuilder implements Builder<Branding, BrandingBuilder> {
  _$Branding? _$v;

  StoreColorsBuilder? _colors;
  StoreColorsBuilder get colors => _$this._colors ??= StoreColorsBuilder();
  set colors(StoreColorsBuilder? colors) => _$this._colors = colors;

  String? _copyrights;
  String? get copyrights => _$this._copyrights;
  set copyrights(String? copyrights) => _$this._copyrights = copyrights;

  String? _cover;
  String? get cover => _$this._cover;
  set cover(String? cover) => _$this._cover = cover;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  String? _icon;
  String? get icon => _$this._icon;
  set icon(String? icon) => _$this._icon = icon;

  String? _logo;
  String? get logo => _$this._logo;
  set logo(String? logo) => _$this._logo = logo;

  String? _mobileAppLogo;
  String? get mobileAppLogo => _$this._mobileAppLogo;
  set mobileAppLogo(String? mobileAppLogo) =>
      _$this._mobileAppLogo = mobileAppLogo;

  SEOBuilder? _seo;
  SEOBuilder get seo => _$this._seo ??= SEOBuilder();
  set seo(SEOBuilder? seo) => _$this._seo = seo;

  BrandingBuilder() {
    Branding._defaults(this);
  }

  BrandingBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _colors = $v.colors.toBuilder();
      _copyrights = $v.copyrights;
      _cover = $v.cover;
      _description = $v.description;
      _icon = $v.icon;
      _logo = $v.logo;
      _mobileAppLogo = $v.mobileAppLogo;
      _seo = $v.seo?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Branding other) {
    _$v = other as _$Branding;
  }

  @override
  void update(void Function(BrandingBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Branding build() => _build();

  _$Branding _build() {
    _$Branding _$result;
    try {
      _$result =
          _$v ??
          _$Branding._(
            colors: colors.build(),
            copyrights: copyrights,
            cover: cover,
            description: description,
            icon: icon,
            logo: logo,
            mobileAppLogo: mobileAppLogo,
            seo: _seo?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'colors';
        colors.build();

        _$failedField = 'seo';
        _seo?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'Branding',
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
