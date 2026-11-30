// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pagination_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PaginationRequest extends PaginationRequest {
  @override
  final String? cursor;
  @override
  final int? limit;

  factory _$PaginationRequest([
    void Function(PaginationRequestBuilder)? updates,
  ]) => (PaginationRequestBuilder()..update(updates))._build();

  _$PaginationRequest._({this.cursor, this.limit}) : super._();
  @override
  PaginationRequest rebuild(void Function(PaginationRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PaginationRequestBuilder toBuilder() =>
      PaginationRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PaginationRequest &&
        cursor == other.cursor &&
        limit == other.limit;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, cursor.hashCode);
    _$hash = $jc(_$hash, limit.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PaginationRequest')
          ..add('cursor', cursor)
          ..add('limit', limit))
        .toString();
  }
}

class PaginationRequestBuilder
    implements Builder<PaginationRequest, PaginationRequestBuilder> {
  _$PaginationRequest? _$v;

  String? _cursor;
  String? get cursor => _$this._cursor;
  set cursor(String? cursor) => _$this._cursor = cursor;

  int? _limit;
  int? get limit => _$this._limit;
  set limit(int? limit) => _$this._limit = limit;

  PaginationRequestBuilder() {
    PaginationRequest._defaults(this);
  }

  PaginationRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _cursor = $v.cursor;
      _limit = $v.limit;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PaginationRequest other) {
    _$v = other as _$PaginationRequest;
  }

  @override
  void update(void Function(PaginationRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PaginationRequest build() => _build();

  _$PaginationRequest _build() {
    final _$result = _$v ?? _$PaginationRequest._(cursor: cursor, limit: limit);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
