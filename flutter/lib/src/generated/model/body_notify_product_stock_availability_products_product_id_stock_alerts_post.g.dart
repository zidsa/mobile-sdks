// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'body_notify_product_stock_availability_products_product_id_stock_alerts_post.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BodyNotifyProductStockAvailabilityProductsProductIdStockAlertsPost
    extends BodyNotifyProductStockAvailabilityProductsProductIdStockAlertsPost {
  @override
  final String customerEmail;
  @override
  final String? customerName;
  @override
  final String? customerPhoneNumber;

  factory _$BodyNotifyProductStockAvailabilityProductsProductIdStockAlertsPost([
    void Function(
      BodyNotifyProductStockAvailabilityProductsProductIdStockAlertsPostBuilder,
    )?
    updates,
  ]) =>
      (BodyNotifyProductStockAvailabilityProductsProductIdStockAlertsPostBuilder()
            ..update(updates))
          ._build();

  _$BodyNotifyProductStockAvailabilityProductsProductIdStockAlertsPost._({
    required this.customerEmail,
    this.customerName,
    this.customerPhoneNumber,
  }) : super._();
  @override
  BodyNotifyProductStockAvailabilityProductsProductIdStockAlertsPost rebuild(
    void Function(
      BodyNotifyProductStockAvailabilityProductsProductIdStockAlertsPostBuilder,
    )
    updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  BodyNotifyProductStockAvailabilityProductsProductIdStockAlertsPostBuilder
  toBuilder() =>
      BodyNotifyProductStockAvailabilityProductsProductIdStockAlertsPostBuilder()
        ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other
            is BodyNotifyProductStockAvailabilityProductsProductIdStockAlertsPost &&
        customerEmail == other.customerEmail &&
        customerName == other.customerName &&
        customerPhoneNumber == other.customerPhoneNumber;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, customerEmail.hashCode);
    _$hash = $jc(_$hash, customerName.hashCode);
    _$hash = $jc(_$hash, customerPhoneNumber.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'BodyNotifyProductStockAvailabilityProductsProductIdStockAlertsPost',
          )
          ..add('customerEmail', customerEmail)
          ..add('customerName', customerName)
          ..add('customerPhoneNumber', customerPhoneNumber))
        .toString();
  }
}

class BodyNotifyProductStockAvailabilityProductsProductIdStockAlertsPostBuilder
    implements
        Builder<
          BodyNotifyProductStockAvailabilityProductsProductIdStockAlertsPost,
          BodyNotifyProductStockAvailabilityProductsProductIdStockAlertsPostBuilder
        > {
  _$BodyNotifyProductStockAvailabilityProductsProductIdStockAlertsPost? _$v;

  String? _customerEmail;
  String? get customerEmail => _$this._customerEmail;
  set customerEmail(String? customerEmail) =>
      _$this._customerEmail = customerEmail;

  String? _customerName;
  String? get customerName => _$this._customerName;
  set customerName(String? customerName) => _$this._customerName = customerName;

  String? _customerPhoneNumber;
  String? get customerPhoneNumber => _$this._customerPhoneNumber;
  set customerPhoneNumber(String? customerPhoneNumber) =>
      _$this._customerPhoneNumber = customerPhoneNumber;

  BodyNotifyProductStockAvailabilityProductsProductIdStockAlertsPostBuilder() {
    BodyNotifyProductStockAvailabilityProductsProductIdStockAlertsPost._defaults(
      this,
    );
  }

  BodyNotifyProductStockAvailabilityProductsProductIdStockAlertsPostBuilder
  get _$this {
    final $v = _$v;
    if ($v != null) {
      _customerEmail = $v.customerEmail;
      _customerName = $v.customerName;
      _customerPhoneNumber = $v.customerPhoneNumber;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(
    BodyNotifyProductStockAvailabilityProductsProductIdStockAlertsPost other,
  ) {
    _$v =
        other
            as _$BodyNotifyProductStockAvailabilityProductsProductIdStockAlertsPost;
  }

  @override
  void update(
    void Function(
      BodyNotifyProductStockAvailabilityProductsProductIdStockAlertsPostBuilder,
    )?
    updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  BodyNotifyProductStockAvailabilityProductsProductIdStockAlertsPost build() =>
      _build();

  _$BodyNotifyProductStockAvailabilityProductsProductIdStockAlertsPost
  _build() {
    final _$result =
        _$v ??
        _$BodyNotifyProductStockAvailabilityProductsProductIdStockAlertsPost._(
          customerEmail: BuiltValueNullFieldError.checkNotNull(
            customerEmail,
            r'BodyNotifyProductStockAvailabilityProductsProductIdStockAlertsPost',
            'customerEmail',
          ),
          customerName: customerName,
          customerPhoneNumber: customerPhoneNumber,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
