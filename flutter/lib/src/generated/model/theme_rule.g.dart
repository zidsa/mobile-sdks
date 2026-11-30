// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'theme_rule.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ThemeRule extends ThemeRule {
  @override
  final BuiltList<String>? countries;
  @override
  final String? id;
  @override
  final int? priority;
  @override
  final BuiltMap<String, JsonObject?>? ruleConfig;
  @override
  final JsonObject? ruleType;
  @override
  final Theme theme;

  factory _$ThemeRule([void Function(ThemeRuleBuilder)? updates]) =>
      (ThemeRuleBuilder()..update(updates))._build();

  _$ThemeRule._({
    this.countries,
    this.id,
    this.priority,
    this.ruleConfig,
    this.ruleType,
    required this.theme,
  }) : super._();
  @override
  ThemeRule rebuild(void Function(ThemeRuleBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ThemeRuleBuilder toBuilder() => ThemeRuleBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ThemeRule &&
        countries == other.countries &&
        id == other.id &&
        priority == other.priority &&
        ruleConfig == other.ruleConfig &&
        ruleType == other.ruleType &&
        theme == other.theme;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, countries.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, priority.hashCode);
    _$hash = $jc(_$hash, ruleConfig.hashCode);
    _$hash = $jc(_$hash, ruleType.hashCode);
    _$hash = $jc(_$hash, theme.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ThemeRule')
          ..add('countries', countries)
          ..add('id', id)
          ..add('priority', priority)
          ..add('ruleConfig', ruleConfig)
          ..add('ruleType', ruleType)
          ..add('theme', theme))
        .toString();
  }
}

class ThemeRuleBuilder implements Builder<ThemeRule, ThemeRuleBuilder> {
  _$ThemeRule? _$v;

  ListBuilder<String>? _countries;
  ListBuilder<String> get countries =>
      _$this._countries ??= ListBuilder<String>();
  set countries(ListBuilder<String>? countries) =>
      _$this._countries = countries;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  int? _priority;
  int? get priority => _$this._priority;
  set priority(int? priority) => _$this._priority = priority;

  MapBuilder<String, JsonObject?>? _ruleConfig;
  MapBuilder<String, JsonObject?> get ruleConfig =>
      _$this._ruleConfig ??= MapBuilder<String, JsonObject?>();
  set ruleConfig(MapBuilder<String, JsonObject?>? ruleConfig) =>
      _$this._ruleConfig = ruleConfig;

  JsonObject? _ruleType;
  JsonObject? get ruleType => _$this._ruleType;
  set ruleType(JsonObject? ruleType) => _$this._ruleType = ruleType;

  ThemeBuilder? _theme;
  ThemeBuilder get theme => _$this._theme ??= ThemeBuilder();
  set theme(ThemeBuilder? theme) => _$this._theme = theme;

  ThemeRuleBuilder() {
    ThemeRule._defaults(this);
  }

  ThemeRuleBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _countries = $v.countries?.toBuilder();
      _id = $v.id;
      _priority = $v.priority;
      _ruleConfig = $v.ruleConfig?.toBuilder();
      _ruleType = $v.ruleType;
      _theme = $v.theme.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ThemeRule other) {
    _$v = other as _$ThemeRule;
  }

  @override
  void update(void Function(ThemeRuleBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ThemeRule build() => _build();

  _$ThemeRule _build() {
    _$ThemeRule _$result;
    try {
      _$result =
          _$v ??
          _$ThemeRule._(
            countries: _countries?.build(),
            id: id,
            priority: priority,
            ruleConfig: _ruleConfig?.build(),
            ruleType: ruleType,
            theme: theme.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'countries';
        _countries?.build();

        _$failedField = 'ruleConfig';
        _ruleConfig?.build();

        _$failedField = 'theme';
        theme.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ThemeRule',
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
