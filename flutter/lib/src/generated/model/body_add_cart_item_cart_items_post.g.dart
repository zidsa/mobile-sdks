// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'body_add_cart_item_cart_items_post.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BodyAddCartItemCartItemsPost extends BodyAddCartItemCartItemsPost {
  @override
  final BuiltList<CustomOption>? customFields;
  @override
  final String productId;
  @override
  final int quantity;
  @override
  final String? shareToken;
  @override
  final BuiltList<CartSubItem>? subItems;

  factory _$BodyAddCartItemCartItemsPost([
    void Function(BodyAddCartItemCartItemsPostBuilder)? updates,
  ]) => (BodyAddCartItemCartItemsPostBuilder()..update(updates))._build();

  _$BodyAddCartItemCartItemsPost._({
    this.customFields,
    required this.productId,
    required this.quantity,
    this.shareToken,
    this.subItems,
  }) : super._();
  @override
  BodyAddCartItemCartItemsPost rebuild(
    void Function(BodyAddCartItemCartItemsPostBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  BodyAddCartItemCartItemsPostBuilder toBuilder() =>
      BodyAddCartItemCartItemsPostBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BodyAddCartItemCartItemsPost &&
        customFields == other.customFields &&
        productId == other.productId &&
        quantity == other.quantity &&
        shareToken == other.shareToken &&
        subItems == other.subItems;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, customFields.hashCode);
    _$hash = $jc(_$hash, productId.hashCode);
    _$hash = $jc(_$hash, quantity.hashCode);
    _$hash = $jc(_$hash, shareToken.hashCode);
    _$hash = $jc(_$hash, subItems.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BodyAddCartItemCartItemsPost')
          ..add('customFields', customFields)
          ..add('productId', productId)
          ..add('quantity', quantity)
          ..add('shareToken', shareToken)
          ..add('subItems', subItems))
        .toString();
  }
}

class BodyAddCartItemCartItemsPostBuilder
    implements
        Builder<
          BodyAddCartItemCartItemsPost,
          BodyAddCartItemCartItemsPostBuilder
        > {
  _$BodyAddCartItemCartItemsPost? _$v;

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

  String? _shareToken;
  String? get shareToken => _$this._shareToken;
  set shareToken(String? shareToken) => _$this._shareToken = shareToken;

  ListBuilder<CartSubItem>? _subItems;
  ListBuilder<CartSubItem> get subItems =>
      _$this._subItems ??= ListBuilder<CartSubItem>();
  set subItems(ListBuilder<CartSubItem>? subItems) =>
      _$this._subItems = subItems;

  BodyAddCartItemCartItemsPostBuilder() {
    BodyAddCartItemCartItemsPost._defaults(this);
  }

  BodyAddCartItemCartItemsPostBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _customFields = $v.customFields?.toBuilder();
      _productId = $v.productId;
      _quantity = $v.quantity;
      _shareToken = $v.shareToken;
      _subItems = $v.subItems?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BodyAddCartItemCartItemsPost other) {
    _$v = other as _$BodyAddCartItemCartItemsPost;
  }

  @override
  void update(void Function(BodyAddCartItemCartItemsPostBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BodyAddCartItemCartItemsPost build() => _build();

  _$BodyAddCartItemCartItemsPost _build() {
    _$BodyAddCartItemCartItemsPost _$result;
    try {
      _$result =
          _$v ??
          _$BodyAddCartItemCartItemsPost._(
            customFields: _customFields?.build(),
            productId: BuiltValueNullFieldError.checkNotNull(
              productId,
              r'BodyAddCartItemCartItemsPost',
              'productId',
            ),
            quantity: BuiltValueNullFieldError.checkNotNull(
              quantity,
              r'BodyAddCartItemCartItemsPost',
              'quantity',
            ),
            shareToken: shareToken,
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
          r'BodyAddCartItemCartItemsPost',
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
