// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fulfillment_inventory_list.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$FulfillmentInventoryList extends FulfillmentInventoryList {
  @override
  final int count;
  @override
  final int? page;
  @override
  final int? pageSize;
  @override
  final int pagesCount;
  @override
  final BuiltList<FulfillmentInventory> results;

  factory _$FulfillmentInventoryList([
    void Function(FulfillmentInventoryListBuilder)? updates,
  ]) => (FulfillmentInventoryListBuilder()..update(updates))._build();

  _$FulfillmentInventoryList._({
    required this.count,
    this.page,
    this.pageSize,
    required this.pagesCount,
    required this.results,
  }) : super._();
  @override
  FulfillmentInventoryList rebuild(
    void Function(FulfillmentInventoryListBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  FulfillmentInventoryListBuilder toBuilder() =>
      FulfillmentInventoryListBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is FulfillmentInventoryList &&
        count == other.count &&
        page == other.page &&
        pageSize == other.pageSize &&
        pagesCount == other.pagesCount &&
        results == other.results;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, count.hashCode);
    _$hash = $jc(_$hash, page.hashCode);
    _$hash = $jc(_$hash, pageSize.hashCode);
    _$hash = $jc(_$hash, pagesCount.hashCode);
    _$hash = $jc(_$hash, results.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'FulfillmentInventoryList')
          ..add('count', count)
          ..add('page', page)
          ..add('pageSize', pageSize)
          ..add('pagesCount', pagesCount)
          ..add('results', results))
        .toString();
  }
}

class FulfillmentInventoryListBuilder
    implements
        Builder<FulfillmentInventoryList, FulfillmentInventoryListBuilder> {
  _$FulfillmentInventoryList? _$v;

  int? _count;
  int? get count => _$this._count;
  set count(int? count) => _$this._count = count;

  int? _page;
  int? get page => _$this._page;
  set page(int? page) => _$this._page = page;

  int? _pageSize;
  int? get pageSize => _$this._pageSize;
  set pageSize(int? pageSize) => _$this._pageSize = pageSize;

  int? _pagesCount;
  int? get pagesCount => _$this._pagesCount;
  set pagesCount(int? pagesCount) => _$this._pagesCount = pagesCount;

  ListBuilder<FulfillmentInventory>? _results;
  ListBuilder<FulfillmentInventory> get results =>
      _$this._results ??= ListBuilder<FulfillmentInventory>();
  set results(ListBuilder<FulfillmentInventory>? results) =>
      _$this._results = results;

  FulfillmentInventoryListBuilder() {
    FulfillmentInventoryList._defaults(this);
  }

  FulfillmentInventoryListBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _count = $v.count;
      _page = $v.page;
      _pageSize = $v.pageSize;
      _pagesCount = $v.pagesCount;
      _results = $v.results.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(FulfillmentInventoryList other) {
    _$v = other as _$FulfillmentInventoryList;
  }

  @override
  void update(void Function(FulfillmentInventoryListBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  FulfillmentInventoryList build() => _build();

  _$FulfillmentInventoryList _build() {
    _$FulfillmentInventoryList _$result;
    try {
      _$result =
          _$v ??
          _$FulfillmentInventoryList._(
            count: BuiltValueNullFieldError.checkNotNull(
              count,
              r'FulfillmentInventoryList',
              'count',
            ),
            page: page,
            pageSize: pageSize,
            pagesCount: BuiltValueNullFieldError.checkNotNull(
              pagesCount,
              r'FulfillmentInventoryList',
              'pagesCount',
            ),
            results: results.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'results';
        results.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'FulfillmentInventoryList',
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
