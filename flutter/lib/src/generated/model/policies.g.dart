// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'policies.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Policies extends Policies {
  @override
  final BuiltMap<String, JsonObject?>? complaintsAndSuggestions;
  @override
  final BuiltMap<String, JsonObject?>? licensing;
  @override
  final BuiltMap<String, JsonObject?>? privacyPolicy;
  @override
  final BuiltMap<String, JsonObject?>? returnExchangePolicy;
  @override
  final BuiltMap<String, JsonObject?>? termsAndConditions;

  factory _$Policies([void Function(PoliciesBuilder)? updates]) =>
      (PoliciesBuilder()..update(updates))._build();

  _$Policies._({
    this.complaintsAndSuggestions,
    this.licensing,
    this.privacyPolicy,
    this.returnExchangePolicy,
    this.termsAndConditions,
  }) : super._();
  @override
  Policies rebuild(void Function(PoliciesBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PoliciesBuilder toBuilder() => PoliciesBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Policies &&
        complaintsAndSuggestions == other.complaintsAndSuggestions &&
        licensing == other.licensing &&
        privacyPolicy == other.privacyPolicy &&
        returnExchangePolicy == other.returnExchangePolicy &&
        termsAndConditions == other.termsAndConditions;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, complaintsAndSuggestions.hashCode);
    _$hash = $jc(_$hash, licensing.hashCode);
    _$hash = $jc(_$hash, privacyPolicy.hashCode);
    _$hash = $jc(_$hash, returnExchangePolicy.hashCode);
    _$hash = $jc(_$hash, termsAndConditions.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Policies')
          ..add('complaintsAndSuggestions', complaintsAndSuggestions)
          ..add('licensing', licensing)
          ..add('privacyPolicy', privacyPolicy)
          ..add('returnExchangePolicy', returnExchangePolicy)
          ..add('termsAndConditions', termsAndConditions))
        .toString();
  }
}

class PoliciesBuilder implements Builder<Policies, PoliciesBuilder> {
  _$Policies? _$v;

  MapBuilder<String, JsonObject?>? _complaintsAndSuggestions;
  MapBuilder<String, JsonObject?> get complaintsAndSuggestions =>
      _$this._complaintsAndSuggestions ??= MapBuilder<String, JsonObject?>();
  set complaintsAndSuggestions(
    MapBuilder<String, JsonObject?>? complaintsAndSuggestions,
  ) => _$this._complaintsAndSuggestions = complaintsAndSuggestions;

  MapBuilder<String, JsonObject?>? _licensing;
  MapBuilder<String, JsonObject?> get licensing =>
      _$this._licensing ??= MapBuilder<String, JsonObject?>();
  set licensing(MapBuilder<String, JsonObject?>? licensing) =>
      _$this._licensing = licensing;

  MapBuilder<String, JsonObject?>? _privacyPolicy;
  MapBuilder<String, JsonObject?> get privacyPolicy =>
      _$this._privacyPolicy ??= MapBuilder<String, JsonObject?>();
  set privacyPolicy(MapBuilder<String, JsonObject?>? privacyPolicy) =>
      _$this._privacyPolicy = privacyPolicy;

  MapBuilder<String, JsonObject?>? _returnExchangePolicy;
  MapBuilder<String, JsonObject?> get returnExchangePolicy =>
      _$this._returnExchangePolicy ??= MapBuilder<String, JsonObject?>();
  set returnExchangePolicy(
    MapBuilder<String, JsonObject?>? returnExchangePolicy,
  ) => _$this._returnExchangePolicy = returnExchangePolicy;

  MapBuilder<String, JsonObject?>? _termsAndConditions;
  MapBuilder<String, JsonObject?> get termsAndConditions =>
      _$this._termsAndConditions ??= MapBuilder<String, JsonObject?>();
  set termsAndConditions(MapBuilder<String, JsonObject?>? termsAndConditions) =>
      _$this._termsAndConditions = termsAndConditions;

  PoliciesBuilder() {
    Policies._defaults(this);
  }

  PoliciesBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _complaintsAndSuggestions = $v.complaintsAndSuggestions?.toBuilder();
      _licensing = $v.licensing?.toBuilder();
      _privacyPolicy = $v.privacyPolicy?.toBuilder();
      _returnExchangePolicy = $v.returnExchangePolicy?.toBuilder();
      _termsAndConditions = $v.termsAndConditions?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Policies other) {
    _$v = other as _$Policies;
  }

  @override
  void update(void Function(PoliciesBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Policies build() => _build();

  _$Policies _build() {
    _$Policies _$result;
    try {
      _$result =
          _$v ??
          _$Policies._(
            complaintsAndSuggestions: _complaintsAndSuggestions?.build(),
            licensing: _licensing?.build(),
            privacyPolicy: _privacyPolicy?.build(),
            returnExchangePolicy: _returnExchangePolicy?.build(),
            termsAndConditions: _termsAndConditions?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'complaintsAndSuggestions';
        _complaintsAndSuggestions?.build();
        _$failedField = 'licensing';
        _licensing?.build();
        _$failedField = 'privacyPolicy';
        _privacyPolicy?.build();
        _$failedField = 'returnExchangePolicy';
        _returnExchangePolicy?.build();
        _$failedField = 'termsAndConditions';
        _termsAndConditions?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'Policies',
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
