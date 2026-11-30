// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auto_complete_results.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AutoCompleteResults extends AutoCompleteResults {
  @override
  final BuiltList<AutoCompleteResponse>? results;

  factory _$AutoCompleteResults([
    void Function(AutoCompleteResultsBuilder)? updates,
  ]) => (AutoCompleteResultsBuilder()..update(updates))._build();

  _$AutoCompleteResults._({this.results}) : super._();
  @override
  AutoCompleteResults rebuild(
    void Function(AutoCompleteResultsBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  AutoCompleteResultsBuilder toBuilder() =>
      AutoCompleteResultsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AutoCompleteResults && results == other.results;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, results.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'AutoCompleteResults',
    )..add('results', results)).toString();
  }
}

class AutoCompleteResultsBuilder
    implements Builder<AutoCompleteResults, AutoCompleteResultsBuilder> {
  _$AutoCompleteResults? _$v;

  ListBuilder<AutoCompleteResponse>? _results;
  ListBuilder<AutoCompleteResponse> get results =>
      _$this._results ??= ListBuilder<AutoCompleteResponse>();
  set results(ListBuilder<AutoCompleteResponse>? results) =>
      _$this._results = results;

  AutoCompleteResultsBuilder() {
    AutoCompleteResults._defaults(this);
  }

  AutoCompleteResultsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _results = $v.results?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AutoCompleteResults other) {
    _$v = other as _$AutoCompleteResults;
  }

  @override
  void update(void Function(AutoCompleteResultsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AutoCompleteResults build() => _build();

  _$AutoCompleteResults _build() {
    _$AutoCompleteResults _$result;
    try {
      _$result = _$v ?? _$AutoCompleteResults._(results: _results?.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'results';
        _results?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'AutoCompleteResults',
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
