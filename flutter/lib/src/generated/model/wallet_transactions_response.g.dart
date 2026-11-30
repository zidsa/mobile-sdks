// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wallet_transactions_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$WalletTransactionsResponse extends WalletTransactionsResponse {
  @override
  final int page;
  @override
  final int pageSize;
  @override
  final BuiltList<WalletTransaction> results;
  @override
  final int total;

  factory _$WalletTransactionsResponse([
    void Function(WalletTransactionsResponseBuilder)? updates,
  ]) => (WalletTransactionsResponseBuilder()..update(updates))._build();

  _$WalletTransactionsResponse._({
    required this.page,
    required this.pageSize,
    required this.results,
    required this.total,
  }) : super._();
  @override
  WalletTransactionsResponse rebuild(
    void Function(WalletTransactionsResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  WalletTransactionsResponseBuilder toBuilder() =>
      WalletTransactionsResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is WalletTransactionsResponse &&
        page == other.page &&
        pageSize == other.pageSize &&
        results == other.results &&
        total == other.total;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, page.hashCode);
    _$hash = $jc(_$hash, pageSize.hashCode);
    _$hash = $jc(_$hash, results.hashCode);
    _$hash = $jc(_$hash, total.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'WalletTransactionsResponse')
          ..add('page', page)
          ..add('pageSize', pageSize)
          ..add('results', results)
          ..add('total', total))
        .toString();
  }
}

class WalletTransactionsResponseBuilder
    implements
        Builder<WalletTransactionsResponse, WalletTransactionsResponseBuilder> {
  _$WalletTransactionsResponse? _$v;

  int? _page;
  int? get page => _$this._page;
  set page(int? page) => _$this._page = page;

  int? _pageSize;
  int? get pageSize => _$this._pageSize;
  set pageSize(int? pageSize) => _$this._pageSize = pageSize;

  ListBuilder<WalletTransaction>? _results;
  ListBuilder<WalletTransaction> get results =>
      _$this._results ??= ListBuilder<WalletTransaction>();
  set results(ListBuilder<WalletTransaction>? results) =>
      _$this._results = results;

  int? _total;
  int? get total => _$this._total;
  set total(int? total) => _$this._total = total;

  WalletTransactionsResponseBuilder() {
    WalletTransactionsResponse._defaults(this);
  }

  WalletTransactionsResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _page = $v.page;
      _pageSize = $v.pageSize;
      _results = $v.results.toBuilder();
      _total = $v.total;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(WalletTransactionsResponse other) {
    _$v = other as _$WalletTransactionsResponse;
  }

  @override
  void update(void Function(WalletTransactionsResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  WalletTransactionsResponse build() => _build();

  _$WalletTransactionsResponse _build() {
    _$WalletTransactionsResponse _$result;
    try {
      _$result =
          _$v ??
          _$WalletTransactionsResponse._(
            page: BuiltValueNullFieldError.checkNotNull(
              page,
              r'WalletTransactionsResponse',
              'page',
            ),
            pageSize: BuiltValueNullFieldError.checkNotNull(
              pageSize,
              r'WalletTransactionsResponse',
              'pageSize',
            ),
            results: results.build(),
            total: BuiltValueNullFieldError.checkNotNull(
              total,
              r'WalletTransactionsResponse',
              'total',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'results';
        results.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'WalletTransactionsResponse',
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
