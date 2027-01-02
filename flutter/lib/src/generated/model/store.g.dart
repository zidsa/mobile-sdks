// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'store.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Store extends Store {
  @override
  final JsonObject? cacheTimestamp;
  @override
  final String? category;
  @override
  final BuiltList<CommonModelsCountry>? countries;
  @override
  final CommonModelsCountry? country;
  @override
  final String? email;
  @override
  final String? icon;
  @override
  final int id;
  @override
  final bool? isCustomerLoginRestrictionsEnabled;
  @override
  final Language? language;
  @override
  final BuiltList<Language>? languages;
  @override
  final String? logo;
  @override
  final String? name;
  @override
  final String? permalink;
  @override
  final String? phone;
  @override
  final StoreSettings? settings;
  @override
  final Theme theme;
  @override
  final BuiltList<ThemeRule>? themeRules;
  @override
  final String? timezone;
  @override
  final String? url;
  @override
  final String uuid;

  factory _$Store([void Function(StoreBuilder)? updates]) =>
      (StoreBuilder()..update(updates))._build();

  _$Store._({
    this.cacheTimestamp,
    this.category,
    this.countries,
    this.country,
    this.email,
    this.icon,
    required this.id,
    this.isCustomerLoginRestrictionsEnabled,
    this.language,
    this.languages,
    this.logo,
    this.name,
    this.permalink,
    this.phone,
    this.settings,
    required this.theme,
    this.themeRules,
    this.timezone,
    this.url,
    required this.uuid,
  }) : super._();
  @override
  Store rebuild(void Function(StoreBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  StoreBuilder toBuilder() => StoreBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Store &&
        cacheTimestamp == other.cacheTimestamp &&
        category == other.category &&
        countries == other.countries &&
        country == other.country &&
        email == other.email &&
        icon == other.icon &&
        id == other.id &&
        isCustomerLoginRestrictionsEnabled ==
            other.isCustomerLoginRestrictionsEnabled &&
        language == other.language &&
        languages == other.languages &&
        logo == other.logo &&
        name == other.name &&
        permalink == other.permalink &&
        phone == other.phone &&
        settings == other.settings &&
        theme == other.theme &&
        themeRules == other.themeRules &&
        timezone == other.timezone &&
        url == other.url &&
        uuid == other.uuid;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, cacheTimestamp.hashCode);
    _$hash = $jc(_$hash, category.hashCode);
    _$hash = $jc(_$hash, countries.hashCode);
    _$hash = $jc(_$hash, country.hashCode);
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, icon.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, isCustomerLoginRestrictionsEnabled.hashCode);
    _$hash = $jc(_$hash, language.hashCode);
    _$hash = $jc(_$hash, languages.hashCode);
    _$hash = $jc(_$hash, logo.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, permalink.hashCode);
    _$hash = $jc(_$hash, phone.hashCode);
    _$hash = $jc(_$hash, settings.hashCode);
    _$hash = $jc(_$hash, theme.hashCode);
    _$hash = $jc(_$hash, themeRules.hashCode);
    _$hash = $jc(_$hash, timezone.hashCode);
    _$hash = $jc(_$hash, url.hashCode);
    _$hash = $jc(_$hash, uuid.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Store')
          ..add('cacheTimestamp', cacheTimestamp)
          ..add('category', category)
          ..add('countries', countries)
          ..add('country', country)
          ..add('email', email)
          ..add('icon', icon)
          ..add('id', id)
          ..add(
            'isCustomerLoginRestrictionsEnabled',
            isCustomerLoginRestrictionsEnabled,
          )
          ..add('language', language)
          ..add('languages', languages)
          ..add('logo', logo)
          ..add('name', name)
          ..add('permalink', permalink)
          ..add('phone', phone)
          ..add('settings', settings)
          ..add('theme', theme)
          ..add('themeRules', themeRules)
          ..add('timezone', timezone)
          ..add('url', url)
          ..add('uuid', uuid))
        .toString();
  }
}

class StoreBuilder implements Builder<Store, StoreBuilder> {
  _$Store? _$v;

  JsonObject? _cacheTimestamp;
  JsonObject? get cacheTimestamp => _$this._cacheTimestamp;
  set cacheTimestamp(JsonObject? cacheTimestamp) =>
      _$this._cacheTimestamp = cacheTimestamp;

  String? _category;
  String? get category => _$this._category;
  set category(String? category) => _$this._category = category;

  ListBuilder<CommonModelsCountry>? _countries;
  ListBuilder<CommonModelsCountry> get countries =>
      _$this._countries ??= ListBuilder<CommonModelsCountry>();
  set countries(ListBuilder<CommonModelsCountry>? countries) =>
      _$this._countries = countries;

  CommonModelsCountryBuilder? _country;
  CommonModelsCountryBuilder get country =>
      _$this._country ??= CommonModelsCountryBuilder();
  set country(CommonModelsCountryBuilder? country) => _$this._country = country;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  String? _icon;
  String? get icon => _$this._icon;
  set icon(String? icon) => _$this._icon = icon;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  bool? _isCustomerLoginRestrictionsEnabled;
  bool? get isCustomerLoginRestrictionsEnabled =>
      _$this._isCustomerLoginRestrictionsEnabled;
  set isCustomerLoginRestrictionsEnabled(
    bool? isCustomerLoginRestrictionsEnabled,
  ) => _$this._isCustomerLoginRestrictionsEnabled =
      isCustomerLoginRestrictionsEnabled;

  LanguageBuilder? _language;
  LanguageBuilder get language => _$this._language ??= LanguageBuilder();
  set language(LanguageBuilder? language) => _$this._language = language;

  ListBuilder<Language>? _languages;
  ListBuilder<Language> get languages =>
      _$this._languages ??= ListBuilder<Language>();
  set languages(ListBuilder<Language>? languages) =>
      _$this._languages = languages;

  String? _logo;
  String? get logo => _$this._logo;
  set logo(String? logo) => _$this._logo = logo;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _permalink;
  String? get permalink => _$this._permalink;
  set permalink(String? permalink) => _$this._permalink = permalink;

  String? _phone;
  String? get phone => _$this._phone;
  set phone(String? phone) => _$this._phone = phone;

  StoreSettingsBuilder? _settings;
  StoreSettingsBuilder get settings =>
      _$this._settings ??= StoreSettingsBuilder();
  set settings(StoreSettingsBuilder? settings) => _$this._settings = settings;

  ThemeBuilder? _theme;
  ThemeBuilder get theme => _$this._theme ??= ThemeBuilder();
  set theme(ThemeBuilder? theme) => _$this._theme = theme;

  ListBuilder<ThemeRule>? _themeRules;
  ListBuilder<ThemeRule> get themeRules =>
      _$this._themeRules ??= ListBuilder<ThemeRule>();
  set themeRules(ListBuilder<ThemeRule>? themeRules) =>
      _$this._themeRules = themeRules;

  String? _timezone;
  String? get timezone => _$this._timezone;
  set timezone(String? timezone) => _$this._timezone = timezone;

  String? _url;
  String? get url => _$this._url;
  set url(String? url) => _$this._url = url;

  String? _uuid;
  String? get uuid => _$this._uuid;
  set uuid(String? uuid) => _$this._uuid = uuid;

  StoreBuilder() {
    Store._defaults(this);
  }

  StoreBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _cacheTimestamp = $v.cacheTimestamp;
      _category = $v.category;
      _countries = $v.countries?.toBuilder();
      _country = $v.country?.toBuilder();
      _email = $v.email;
      _icon = $v.icon;
      _id = $v.id;
      _isCustomerLoginRestrictionsEnabled =
          $v.isCustomerLoginRestrictionsEnabled;
      _language = $v.language?.toBuilder();
      _languages = $v.languages?.toBuilder();
      _logo = $v.logo;
      _name = $v.name;
      _permalink = $v.permalink;
      _phone = $v.phone;
      _settings = $v.settings?.toBuilder();
      _theme = $v.theme.toBuilder();
      _themeRules = $v.themeRules?.toBuilder();
      _timezone = $v.timezone;
      _url = $v.url;
      _uuid = $v.uuid;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Store other) {
    _$v = other as _$Store;
  }

  @override
  void update(void Function(StoreBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Store build() => _build();

  _$Store _build() {
    _$Store _$result;
    try {
      _$result =
          _$v ??
          _$Store._(
            cacheTimestamp: cacheTimestamp,
            category: category,
            countries: _countries?.build(),
            country: _country?.build(),
            email: email,
            icon: icon,
            id: BuiltValueNullFieldError.checkNotNull(id, r'Store', 'id'),
            isCustomerLoginRestrictionsEnabled:
                isCustomerLoginRestrictionsEnabled,
            language: _language?.build(),
            languages: _languages?.build(),
            logo: logo,
            name: name,
            permalink: permalink,
            phone: phone,
            settings: _settings?.build(),
            theme: theme.build(),
            themeRules: _themeRules?.build(),
            timezone: timezone,
            url: url,
            uuid: BuiltValueNullFieldError.checkNotNull(uuid, r'Store', 'uuid'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'countries';
        _countries?.build();
        _$failedField = 'country';
        _country?.build();

        _$failedField = 'language';
        _language?.build();
        _$failedField = 'languages';
        _languages?.build();

        _$failedField = 'settings';
        _settings?.build();
        _$failedField = 'theme';
        theme.build();
        _$failedField = 'themeRules';
        _themeRules?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(r'Store', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
