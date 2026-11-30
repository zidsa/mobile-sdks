// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_product_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$GetProductResponse extends GetProductResponse {
  @override
  final UcpModelsCatalogProduct product;
  @override
  final ResponseMetadata ucp;

  factory _$GetProductResponse([
    void Function(GetProductResponseBuilder)? updates,
  ]) => (GetProductResponseBuilder()..update(updates))._build();

  _$GetProductResponse._({required this.product, required this.ucp})
    : super._();
  @override
  GetProductResponse rebuild(
    void Function(GetProductResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  GetProductResponseBuilder toBuilder() =>
      GetProductResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GetProductResponse &&
        product == other.product &&
        ucp == other.ucp;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, product.hashCode);
    _$hash = $jc(_$hash, ucp.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GetProductResponse')
          ..add('product', product)
          ..add('ucp', ucp))
        .toString();
  }
}

class GetProductResponseBuilder
    implements Builder<GetProductResponse, GetProductResponseBuilder> {
  _$GetProductResponse? _$v;

  UcpModelsCatalogProductBuilder? _product;
  UcpModelsCatalogProductBuilder get product =>
      _$this._product ??= UcpModelsCatalogProductBuilder();
  set product(UcpModelsCatalogProductBuilder? product) =>
      _$this._product = product;

  ResponseMetadataBuilder? _ucp;
  ResponseMetadataBuilder get ucp => _$this._ucp ??= ResponseMetadataBuilder();
  set ucp(ResponseMetadataBuilder? ucp) => _$this._ucp = ucp;

  GetProductResponseBuilder() {
    GetProductResponse._defaults(this);
  }

  GetProductResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _product = $v.product.toBuilder();
      _ucp = $v.ucp.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GetProductResponse other) {
    _$v = other as _$GetProductResponse;
  }

  @override
  void update(void Function(GetProductResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GetProductResponse build() => _build();

  _$GetProductResponse _build() {
    _$GetProductResponse _$result;
    try {
      _$result =
          _$v ??
          _$GetProductResponse._(product: product.build(), ucp: ucp.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'product';
        product.build();
        _$failedField = 'ucp';
        ucp.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'GetProductResponse',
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
