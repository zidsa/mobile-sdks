// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auto_complete_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AutoCompleteResponse extends AutoCompleteResponse {
  @override
  final String? description;
  @override
  final String? id;
  @override
  final BuiltList<String>? terms;

  factory _$AutoCompleteResponse([
    void Function(AutoCompleteResponseBuilder)? updates,
  ]) => (AutoCompleteResponseBuilder()..update(updates))._build();

  _$AutoCompleteResponse._({this.description, this.id, this.terms}) : super._();
  @override
  AutoCompleteResponse rebuild(
    void Function(AutoCompleteResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  AutoCompleteResponseBuilder toBuilder() =>
      AutoCompleteResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AutoCompleteResponse &&
        description == other.description &&
        id == other.id &&
        terms == other.terms;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, terms.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AutoCompleteResponse')
          ..add('description', description)
          ..add('id', id)
          ..add('terms', terms))
        .toString();
  }
}

class AutoCompleteResponseBuilder
    implements Builder<AutoCompleteResponse, AutoCompleteResponseBuilder> {
  _$AutoCompleteResponse? _$v;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  ListBuilder<String>? _terms;
  ListBuilder<String> get terms => _$this._terms ??= ListBuilder<String>();
  set terms(ListBuilder<String>? terms) => _$this._terms = terms;

  AutoCompleteResponseBuilder() {
    AutoCompleteResponse._defaults(this);
  }

  AutoCompleteResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _description = $v.description;
      _id = $v.id;
      _terms = $v.terms?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AutoCompleteResponse other) {
    _$v = other as _$AutoCompleteResponse;
  }

  @override
  void update(void Function(AutoCompleteResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AutoCompleteResponse build() => _build();

  _$AutoCompleteResponse _build() {
    _$AutoCompleteResponse _$result;
    try {
      _$result =
          _$v ??
          _$AutoCompleteResponse._(
            description: description,
            id: id,
            terms: _terms?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'terms';
        _terms?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'AutoCompleteResponse',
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
