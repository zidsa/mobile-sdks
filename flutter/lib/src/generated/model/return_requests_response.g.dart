// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'return_requests_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ReturnRequestsResponse extends ReturnRequestsResponse {
  @override
  final BuiltList<ReturnRequestSummary> returnRequests;

  factory _$ReturnRequestsResponse([
    void Function(ReturnRequestsResponseBuilder)? updates,
  ]) => (ReturnRequestsResponseBuilder()..update(updates))._build();

  _$ReturnRequestsResponse._({required this.returnRequests}) : super._();
  @override
  ReturnRequestsResponse rebuild(
    void Function(ReturnRequestsResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ReturnRequestsResponseBuilder toBuilder() =>
      ReturnRequestsResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ReturnRequestsResponse &&
        returnRequests == other.returnRequests;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, returnRequests.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'ReturnRequestsResponse',
    )..add('returnRequests', returnRequests)).toString();
  }
}

class ReturnRequestsResponseBuilder
    implements Builder<ReturnRequestsResponse, ReturnRequestsResponseBuilder> {
  _$ReturnRequestsResponse? _$v;

  ListBuilder<ReturnRequestSummary>? _returnRequests;
  ListBuilder<ReturnRequestSummary> get returnRequests =>
      _$this._returnRequests ??= ListBuilder<ReturnRequestSummary>();
  set returnRequests(ListBuilder<ReturnRequestSummary>? returnRequests) =>
      _$this._returnRequests = returnRequests;

  ReturnRequestsResponseBuilder() {
    ReturnRequestsResponse._defaults(this);
  }

  ReturnRequestsResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _returnRequests = $v.returnRequests.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ReturnRequestsResponse other) {
    _$v = other as _$ReturnRequestsResponse;
  }

  @override
  void update(void Function(ReturnRequestsResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ReturnRequestsResponse build() => _build();

  _$ReturnRequestsResponse _build() {
    _$ReturnRequestsResponse _$result;
    try {
      _$result =
          _$v ??
          _$ReturnRequestsResponse._(returnRequests: returnRequests.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'returnRequests';
        returnRequests.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ReturnRequestsResponse',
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
