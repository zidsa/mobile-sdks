// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lookup_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$LookupResponse extends LookupResponse {
  @override
  final BuiltList<Message>? messages;
  @override
  final BuiltList<UcpModelsCatalogProduct> products;
  @override
  final ResponseMetadata ucp;

  factory _$LookupResponse([void Function(LookupResponseBuilder)? updates]) =>
      (LookupResponseBuilder()..update(updates))._build();

  _$LookupResponse._({this.messages, required this.products, required this.ucp})
    : super._();
  @override
  LookupResponse rebuild(void Function(LookupResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  LookupResponseBuilder toBuilder() => LookupResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is LookupResponse &&
        messages == other.messages &&
        products == other.products &&
        ucp == other.ucp;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, messages.hashCode);
    _$hash = $jc(_$hash, products.hashCode);
    _$hash = $jc(_$hash, ucp.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'LookupResponse')
          ..add('messages', messages)
          ..add('products', products)
          ..add('ucp', ucp))
        .toString();
  }
}

class LookupResponseBuilder
    implements Builder<LookupResponse, LookupResponseBuilder> {
  _$LookupResponse? _$v;

  ListBuilder<Message>? _messages;
  ListBuilder<Message> get messages =>
      _$this._messages ??= ListBuilder<Message>();
  set messages(ListBuilder<Message>? messages) => _$this._messages = messages;

  ListBuilder<UcpModelsCatalogProduct>? _products;
  ListBuilder<UcpModelsCatalogProduct> get products =>
      _$this._products ??= ListBuilder<UcpModelsCatalogProduct>();
  set products(ListBuilder<UcpModelsCatalogProduct>? products) =>
      _$this._products = products;

  ResponseMetadataBuilder? _ucp;
  ResponseMetadataBuilder get ucp => _$this._ucp ??= ResponseMetadataBuilder();
  set ucp(ResponseMetadataBuilder? ucp) => _$this._ucp = ucp;

  LookupResponseBuilder() {
    LookupResponse._defaults(this);
  }

  LookupResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _messages = $v.messages?.toBuilder();
      _products = $v.products.toBuilder();
      _ucp = $v.ucp.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(LookupResponse other) {
    _$v = other as _$LookupResponse;
  }

  @override
  void update(void Function(LookupResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  LookupResponse build() => _build();

  _$LookupResponse _build() {
    _$LookupResponse _$result;
    try {
      _$result =
          _$v ??
          _$LookupResponse._(
            messages: _messages?.build(),
            products: products.build(),
            ucp: ucp.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'messages';
        _messages?.build();
        _$failedField = 'products';
        products.build();
        _$failedField = 'ucp';
        ucp.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'LookupResponse',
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
