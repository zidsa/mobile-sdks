// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'return_summary_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ReturnSummaryRequest extends ReturnSummaryRequest {
  @override
  final int? addressId;
  @override
  final BuiltList<ReturnSummaryProduct> products;

  factory _$ReturnSummaryRequest([
    void Function(ReturnSummaryRequestBuilder)? updates,
  ]) => (ReturnSummaryRequestBuilder()..update(updates))._build();

  _$ReturnSummaryRequest._({this.addressId, required this.products})
    : super._();
  @override
  ReturnSummaryRequest rebuild(
    void Function(ReturnSummaryRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ReturnSummaryRequestBuilder toBuilder() =>
      ReturnSummaryRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ReturnSummaryRequest &&
        addressId == other.addressId &&
        products == other.products;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, addressId.hashCode);
    _$hash = $jc(_$hash, products.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ReturnSummaryRequest')
          ..add('addressId', addressId)
          ..add('products', products))
        .toString();
  }
}

class ReturnSummaryRequestBuilder
    implements Builder<ReturnSummaryRequest, ReturnSummaryRequestBuilder> {
  _$ReturnSummaryRequest? _$v;

  int? _addressId;
  int? get addressId => _$this._addressId;
  set addressId(int? addressId) => _$this._addressId = addressId;

  ListBuilder<ReturnSummaryProduct>? _products;
  ListBuilder<ReturnSummaryProduct> get products =>
      _$this._products ??= ListBuilder<ReturnSummaryProduct>();
  set products(ListBuilder<ReturnSummaryProduct>? products) =>
      _$this._products = products;

  ReturnSummaryRequestBuilder() {
    ReturnSummaryRequest._defaults(this);
  }

  ReturnSummaryRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _addressId = $v.addressId;
      _products = $v.products.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ReturnSummaryRequest other) {
    _$v = other as _$ReturnSummaryRequest;
  }

  @override
  void update(void Function(ReturnSummaryRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ReturnSummaryRequest build() => _build();

  _$ReturnSummaryRequest _build() {
    _$ReturnSummaryRequest _$result;
    try {
      _$result =
          _$v ??
          _$ReturnSummaryRequest._(
            addressId: addressId,
            products: products.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'products';
        products.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ReturnSummaryRequest',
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
