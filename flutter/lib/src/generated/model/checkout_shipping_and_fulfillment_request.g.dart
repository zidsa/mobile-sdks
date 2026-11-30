// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'checkout_shipping_and_fulfillment_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const CheckoutShippingAndFulfillmentRequestFulfillmentTypeEnum
_$checkoutShippingAndFulfillmentRequestFulfillmentTypeEnum_delivery =
    const CheckoutShippingAndFulfillmentRequestFulfillmentTypeEnum._(
      'delivery',
    );
const CheckoutShippingAndFulfillmentRequestFulfillmentTypeEnum
_$checkoutShippingAndFulfillmentRequestFulfillmentTypeEnum_pickup =
    const CheckoutShippingAndFulfillmentRequestFulfillmentTypeEnum._('pickup');

CheckoutShippingAndFulfillmentRequestFulfillmentTypeEnum
_$checkoutShippingAndFulfillmentRequestFulfillmentTypeEnumValueOf(String name) {
  switch (name) {
    case 'delivery':
      return _$checkoutShippingAndFulfillmentRequestFulfillmentTypeEnum_delivery;
    case 'pickup':
      return _$checkoutShippingAndFulfillmentRequestFulfillmentTypeEnum_pickup;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<CheckoutShippingAndFulfillmentRequestFulfillmentTypeEnum>
_$checkoutShippingAndFulfillmentRequestFulfillmentTypeEnumValues =
    BuiltSet<CheckoutShippingAndFulfillmentRequestFulfillmentTypeEnum>(
      const <CheckoutShippingAndFulfillmentRequestFulfillmentTypeEnum>[
        _$checkoutShippingAndFulfillmentRequestFulfillmentTypeEnum_delivery,
        _$checkoutShippingAndFulfillmentRequestFulfillmentTypeEnum_pickup,
      ],
    );

Serializer<CheckoutShippingAndFulfillmentRequestFulfillmentTypeEnum>
_$checkoutShippingAndFulfillmentRequestFulfillmentTypeEnumSerializer =
    _$CheckoutShippingAndFulfillmentRequestFulfillmentTypeEnumSerializer();

class _$CheckoutShippingAndFulfillmentRequestFulfillmentTypeEnumSerializer
    implements
        PrimitiveSerializer<
          CheckoutShippingAndFulfillmentRequestFulfillmentTypeEnum
        > {
  static const Map<String, Object> _toWire = const <String, Object>{
    'delivery': 'delivery',
    'pickup': 'pickup',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'delivery': 'delivery',
    'pickup': 'pickup',
  };

  @override
  final Iterable<Type> types = const <Type>[
    CheckoutShippingAndFulfillmentRequestFulfillmentTypeEnum,
  ];
  @override
  final String wireName =
      'CheckoutShippingAndFulfillmentRequestFulfillmentTypeEnum';

  @override
  Object serialize(
    Serializers serializers,
    CheckoutShippingAndFulfillmentRequestFulfillmentTypeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  CheckoutShippingAndFulfillmentRequestFulfillmentTypeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => CheckoutShippingAndFulfillmentRequestFulfillmentTypeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$CheckoutShippingAndFulfillmentRequest
    extends CheckoutShippingAndFulfillmentRequest {
  @override
  final CartConsigneeShippingAddress? address;
  @override
  final int? addressId;
  @override
  final CheckoutShippingAndFulfillmentRequestFulfillmentTypeEnum
  fulfillmentType;
  @override
  final String inventoryId;
  @override
  final int? shippingMethodId;

  factory _$CheckoutShippingAndFulfillmentRequest([
    void Function(CheckoutShippingAndFulfillmentRequestBuilder)? updates,
  ]) => (CheckoutShippingAndFulfillmentRequestBuilder()..update(updates))
      ._build();

  _$CheckoutShippingAndFulfillmentRequest._({
    this.address,
    this.addressId,
    required this.fulfillmentType,
    required this.inventoryId,
    this.shippingMethodId,
  }) : super._();
  @override
  CheckoutShippingAndFulfillmentRequest rebuild(
    void Function(CheckoutShippingAndFulfillmentRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  CheckoutShippingAndFulfillmentRequestBuilder toBuilder() =>
      CheckoutShippingAndFulfillmentRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CheckoutShippingAndFulfillmentRequest &&
        address == other.address &&
        addressId == other.addressId &&
        fulfillmentType == other.fulfillmentType &&
        inventoryId == other.inventoryId &&
        shippingMethodId == other.shippingMethodId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, address.hashCode);
    _$hash = $jc(_$hash, addressId.hashCode);
    _$hash = $jc(_$hash, fulfillmentType.hashCode);
    _$hash = $jc(_$hash, inventoryId.hashCode);
    _$hash = $jc(_$hash, shippingMethodId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'CheckoutShippingAndFulfillmentRequest',
          )
          ..add('address', address)
          ..add('addressId', addressId)
          ..add('fulfillmentType', fulfillmentType)
          ..add('inventoryId', inventoryId)
          ..add('shippingMethodId', shippingMethodId))
        .toString();
  }
}

class CheckoutShippingAndFulfillmentRequestBuilder
    implements
        Builder<
          CheckoutShippingAndFulfillmentRequest,
          CheckoutShippingAndFulfillmentRequestBuilder
        > {
  _$CheckoutShippingAndFulfillmentRequest? _$v;

  CartConsigneeShippingAddressBuilder? _address;
  CartConsigneeShippingAddressBuilder get address =>
      _$this._address ??= CartConsigneeShippingAddressBuilder();
  set address(CartConsigneeShippingAddressBuilder? address) =>
      _$this._address = address;

  int? _addressId;
  int? get addressId => _$this._addressId;
  set addressId(int? addressId) => _$this._addressId = addressId;

  CheckoutShippingAndFulfillmentRequestFulfillmentTypeEnum? _fulfillmentType;
  CheckoutShippingAndFulfillmentRequestFulfillmentTypeEnum?
  get fulfillmentType => _$this._fulfillmentType;
  set fulfillmentType(
    CheckoutShippingAndFulfillmentRequestFulfillmentTypeEnum? fulfillmentType,
  ) => _$this._fulfillmentType = fulfillmentType;

  String? _inventoryId;
  String? get inventoryId => _$this._inventoryId;
  set inventoryId(String? inventoryId) => _$this._inventoryId = inventoryId;

  int? _shippingMethodId;
  int? get shippingMethodId => _$this._shippingMethodId;
  set shippingMethodId(int? shippingMethodId) =>
      _$this._shippingMethodId = shippingMethodId;

  CheckoutShippingAndFulfillmentRequestBuilder() {
    CheckoutShippingAndFulfillmentRequest._defaults(this);
  }

  CheckoutShippingAndFulfillmentRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _address = $v.address?.toBuilder();
      _addressId = $v.addressId;
      _fulfillmentType = $v.fulfillmentType;
      _inventoryId = $v.inventoryId;
      _shippingMethodId = $v.shippingMethodId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CheckoutShippingAndFulfillmentRequest other) {
    _$v = other as _$CheckoutShippingAndFulfillmentRequest;
  }

  @override
  void update(
    void Function(CheckoutShippingAndFulfillmentRequestBuilder)? updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  CheckoutShippingAndFulfillmentRequest build() => _build();

  _$CheckoutShippingAndFulfillmentRequest _build() {
    _$CheckoutShippingAndFulfillmentRequest _$result;
    try {
      _$result =
          _$v ??
          _$CheckoutShippingAndFulfillmentRequest._(
            address: _address?.build(),
            addressId: addressId,
            fulfillmentType: BuiltValueNullFieldError.checkNotNull(
              fulfillmentType,
              r'CheckoutShippingAndFulfillmentRequest',
              'fulfillmentType',
            ),
            inventoryId: BuiltValueNullFieldError.checkNotNull(
              inventoryId,
              r'CheckoutShippingAndFulfillmentRequest',
              'inventoryId',
            ),
            shippingMethodId: shippingMethodId,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'address';
        _address?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'CheckoutShippingAndFulfillmentRequest',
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
