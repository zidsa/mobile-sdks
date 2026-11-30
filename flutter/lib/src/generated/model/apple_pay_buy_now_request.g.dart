// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'apple_pay_buy_now_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ApplePayBuyNowRequest extends ApplePayBuyNowRequest {
  @override
  final BuiltList<CustomOption>? customFields;
  @override
  final String productId;
  @override
  final int quantity;
  @override
  final BuiltList<CartSubItem>? subItems;

  factory _$ApplePayBuyNowRequest([
    void Function(ApplePayBuyNowRequestBuilder)? updates,
  ]) => (ApplePayBuyNowRequestBuilder()..update(updates))._build();

  _$ApplePayBuyNowRequest._({
    this.customFields,
    required this.productId,
    required this.quantity,
    this.subItems,
  }) : super._();
  @override
  ApplePayBuyNowRequest rebuild(
    void Function(ApplePayBuyNowRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ApplePayBuyNowRequestBuilder toBuilder() =>
      ApplePayBuyNowRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ApplePayBuyNowRequest &&
        customFields == other.customFields &&
        productId == other.productId &&
        quantity == other.quantity &&
        subItems == other.subItems;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, customFields.hashCode);
    _$hash = $jc(_$hash, productId.hashCode);
    _$hash = $jc(_$hash, quantity.hashCode);
    _$hash = $jc(_$hash, subItems.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ApplePayBuyNowRequest')
          ..add('customFields', customFields)
          ..add('productId', productId)
          ..add('quantity', quantity)
          ..add('subItems', subItems))
        .toString();
  }
}

class ApplePayBuyNowRequestBuilder
    implements Builder<ApplePayBuyNowRequest, ApplePayBuyNowRequestBuilder> {
  _$ApplePayBuyNowRequest? _$v;

  ListBuilder<CustomOption>? _customFields;
  ListBuilder<CustomOption> get customFields =>
      _$this._customFields ??= ListBuilder<CustomOption>();
  set customFields(ListBuilder<CustomOption>? customFields) =>
      _$this._customFields = customFields;

  String? _productId;
  String? get productId => _$this._productId;
  set productId(String? productId) => _$this._productId = productId;

  int? _quantity;
  int? get quantity => _$this._quantity;
  set quantity(int? quantity) => _$this._quantity = quantity;

  ListBuilder<CartSubItem>? _subItems;
  ListBuilder<CartSubItem> get subItems =>
      _$this._subItems ??= ListBuilder<CartSubItem>();
  set subItems(ListBuilder<CartSubItem>? subItems) =>
      _$this._subItems = subItems;

  ApplePayBuyNowRequestBuilder() {
    ApplePayBuyNowRequest._defaults(this);
  }

  ApplePayBuyNowRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _customFields = $v.customFields?.toBuilder();
      _productId = $v.productId;
      _quantity = $v.quantity;
      _subItems = $v.subItems?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ApplePayBuyNowRequest other) {
    _$v = other as _$ApplePayBuyNowRequest;
  }

  @override
  void update(void Function(ApplePayBuyNowRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ApplePayBuyNowRequest build() => _build();

  _$ApplePayBuyNowRequest _build() {
    _$ApplePayBuyNowRequest _$result;
    try {
      _$result =
          _$v ??
          _$ApplePayBuyNowRequest._(
            customFields: _customFields?.build(),
            productId: BuiltValueNullFieldError.checkNotNull(
              productId,
              r'ApplePayBuyNowRequest',
              'productId',
            ),
            quantity: BuiltValueNullFieldError.checkNotNull(
              quantity,
              r'ApplePayBuyNowRequest',
              'quantity',
            ),
            subItems: _subItems?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'customFields';
        _customFields?.build();

        _$failedField = 'subItems';
        _subItems?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ApplePayBuyNowRequest',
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
