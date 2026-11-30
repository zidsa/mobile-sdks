// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'return_request_product.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ReturnRequestProduct extends ReturnRequestProduct {
  @override
  final int? damagedQuantity;
  @override
  final ReturnItemDecision decision;
  @override
  final int id;
  @override
  final BuiltList<ReturnRequestPhoto> images;
  @override
  final String? merchantNote;
  @override
  final String name;
  @override
  final int? notReceivedQuantity;
  @override
  final int orderProductId;
  @override
  final ReturnProductImage? productImage;
  @override
  final int quantity;
  @override
  final String? reasonId;
  @override
  final String reasonText;
  @override
  final int? receivedQuantity;
  @override
  final num unitPrice;
  @override
  final String unitPriceString;

  factory _$ReturnRequestProduct([
    void Function(ReturnRequestProductBuilder)? updates,
  ]) => (ReturnRequestProductBuilder()..update(updates))._build();

  _$ReturnRequestProduct._({
    this.damagedQuantity,
    required this.decision,
    required this.id,
    required this.images,
    this.merchantNote,
    required this.name,
    this.notReceivedQuantity,
    required this.orderProductId,
    this.productImage,
    required this.quantity,
    this.reasonId,
    required this.reasonText,
    this.receivedQuantity,
    required this.unitPrice,
    required this.unitPriceString,
  }) : super._();
  @override
  ReturnRequestProduct rebuild(
    void Function(ReturnRequestProductBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ReturnRequestProductBuilder toBuilder() =>
      ReturnRequestProductBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ReturnRequestProduct &&
        damagedQuantity == other.damagedQuantity &&
        decision == other.decision &&
        id == other.id &&
        images == other.images &&
        merchantNote == other.merchantNote &&
        name == other.name &&
        notReceivedQuantity == other.notReceivedQuantity &&
        orderProductId == other.orderProductId &&
        productImage == other.productImage &&
        quantity == other.quantity &&
        reasonId == other.reasonId &&
        reasonText == other.reasonText &&
        receivedQuantity == other.receivedQuantity &&
        unitPrice == other.unitPrice &&
        unitPriceString == other.unitPriceString;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, damagedQuantity.hashCode);
    _$hash = $jc(_$hash, decision.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, images.hashCode);
    _$hash = $jc(_$hash, merchantNote.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, notReceivedQuantity.hashCode);
    _$hash = $jc(_$hash, orderProductId.hashCode);
    _$hash = $jc(_$hash, productImage.hashCode);
    _$hash = $jc(_$hash, quantity.hashCode);
    _$hash = $jc(_$hash, reasonId.hashCode);
    _$hash = $jc(_$hash, reasonText.hashCode);
    _$hash = $jc(_$hash, receivedQuantity.hashCode);
    _$hash = $jc(_$hash, unitPrice.hashCode);
    _$hash = $jc(_$hash, unitPriceString.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ReturnRequestProduct')
          ..add('damagedQuantity', damagedQuantity)
          ..add('decision', decision)
          ..add('id', id)
          ..add('images', images)
          ..add('merchantNote', merchantNote)
          ..add('name', name)
          ..add('notReceivedQuantity', notReceivedQuantity)
          ..add('orderProductId', orderProductId)
          ..add('productImage', productImage)
          ..add('quantity', quantity)
          ..add('reasonId', reasonId)
          ..add('reasonText', reasonText)
          ..add('receivedQuantity', receivedQuantity)
          ..add('unitPrice', unitPrice)
          ..add('unitPriceString', unitPriceString))
        .toString();
  }
}

class ReturnRequestProductBuilder
    implements Builder<ReturnRequestProduct, ReturnRequestProductBuilder> {
  _$ReturnRequestProduct? _$v;

  int? _damagedQuantity;
  int? get damagedQuantity => _$this._damagedQuantity;
  set damagedQuantity(int? damagedQuantity) =>
      _$this._damagedQuantity = damagedQuantity;

  ReturnItemDecisionBuilder? _decision;
  ReturnItemDecisionBuilder get decision =>
      _$this._decision ??= ReturnItemDecisionBuilder();
  set decision(ReturnItemDecisionBuilder? decision) =>
      _$this._decision = decision;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  ListBuilder<ReturnRequestPhoto>? _images;
  ListBuilder<ReturnRequestPhoto> get images =>
      _$this._images ??= ListBuilder<ReturnRequestPhoto>();
  set images(ListBuilder<ReturnRequestPhoto>? images) =>
      _$this._images = images;

  String? _merchantNote;
  String? get merchantNote => _$this._merchantNote;
  set merchantNote(String? merchantNote) => _$this._merchantNote = merchantNote;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  int? _notReceivedQuantity;
  int? get notReceivedQuantity => _$this._notReceivedQuantity;
  set notReceivedQuantity(int? notReceivedQuantity) =>
      _$this._notReceivedQuantity = notReceivedQuantity;

  int? _orderProductId;
  int? get orderProductId => _$this._orderProductId;
  set orderProductId(int? orderProductId) =>
      _$this._orderProductId = orderProductId;

  ReturnProductImageBuilder? _productImage;
  ReturnProductImageBuilder get productImage =>
      _$this._productImage ??= ReturnProductImageBuilder();
  set productImage(ReturnProductImageBuilder? productImage) =>
      _$this._productImage = productImage;

  int? _quantity;
  int? get quantity => _$this._quantity;
  set quantity(int? quantity) => _$this._quantity = quantity;

  String? _reasonId;
  String? get reasonId => _$this._reasonId;
  set reasonId(String? reasonId) => _$this._reasonId = reasonId;

  String? _reasonText;
  String? get reasonText => _$this._reasonText;
  set reasonText(String? reasonText) => _$this._reasonText = reasonText;

  int? _receivedQuantity;
  int? get receivedQuantity => _$this._receivedQuantity;
  set receivedQuantity(int? receivedQuantity) =>
      _$this._receivedQuantity = receivedQuantity;

  num? _unitPrice;
  num? get unitPrice => _$this._unitPrice;
  set unitPrice(num? unitPrice) => _$this._unitPrice = unitPrice;

  String? _unitPriceString;
  String? get unitPriceString => _$this._unitPriceString;
  set unitPriceString(String? unitPriceString) =>
      _$this._unitPriceString = unitPriceString;

  ReturnRequestProductBuilder() {
    ReturnRequestProduct._defaults(this);
  }

  ReturnRequestProductBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _damagedQuantity = $v.damagedQuantity;
      _decision = $v.decision.toBuilder();
      _id = $v.id;
      _images = $v.images.toBuilder();
      _merchantNote = $v.merchantNote;
      _name = $v.name;
      _notReceivedQuantity = $v.notReceivedQuantity;
      _orderProductId = $v.orderProductId;
      _productImage = $v.productImage?.toBuilder();
      _quantity = $v.quantity;
      _reasonId = $v.reasonId;
      _reasonText = $v.reasonText;
      _receivedQuantity = $v.receivedQuantity;
      _unitPrice = $v.unitPrice;
      _unitPriceString = $v.unitPriceString;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ReturnRequestProduct other) {
    _$v = other as _$ReturnRequestProduct;
  }

  @override
  void update(void Function(ReturnRequestProductBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ReturnRequestProduct build() => _build();

  _$ReturnRequestProduct _build() {
    _$ReturnRequestProduct _$result;
    try {
      _$result =
          _$v ??
          _$ReturnRequestProduct._(
            damagedQuantity: damagedQuantity,
            decision: decision.build(),
            id: BuiltValueNullFieldError.checkNotNull(
              id,
              r'ReturnRequestProduct',
              'id',
            ),
            images: images.build(),
            merchantNote: merchantNote,
            name: BuiltValueNullFieldError.checkNotNull(
              name,
              r'ReturnRequestProduct',
              'name',
            ),
            notReceivedQuantity: notReceivedQuantity,
            orderProductId: BuiltValueNullFieldError.checkNotNull(
              orderProductId,
              r'ReturnRequestProduct',
              'orderProductId',
            ),
            productImage: _productImage?.build(),
            quantity: BuiltValueNullFieldError.checkNotNull(
              quantity,
              r'ReturnRequestProduct',
              'quantity',
            ),
            reasonId: reasonId,
            reasonText: BuiltValueNullFieldError.checkNotNull(
              reasonText,
              r'ReturnRequestProduct',
              'reasonText',
            ),
            receivedQuantity: receivedQuantity,
            unitPrice: BuiltValueNullFieldError.checkNotNull(
              unitPrice,
              r'ReturnRequestProduct',
              'unitPrice',
            ),
            unitPriceString: BuiltValueNullFieldError.checkNotNull(
              unitPriceString,
              r'ReturnRequestProduct',
              'unitPriceString',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'decision';
        decision.build();

        _$failedField = 'images';
        images.build();

        _$failedField = 'productImage';
        _productImage?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ReturnRequestProduct',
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
