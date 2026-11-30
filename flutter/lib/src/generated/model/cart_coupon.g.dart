// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_coupon.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const CartCouponCouponTypeEnum _$cartCouponCouponTypeEnum_merchant =
    const CartCouponCouponTypeEnum._('merchant');
const CartCouponCouponTypeEnum _$cartCouponCouponTypeEnum_reseller =
    const CartCouponCouponTypeEnum._('reseller');
const CartCouponCouponTypeEnum _$cartCouponCouponTypeEnum_customerReferral =
    const CartCouponCouponTypeEnum._('customerReferral');

CartCouponCouponTypeEnum _$cartCouponCouponTypeEnumValueOf(String name) {
  switch (name) {
    case 'merchant':
      return _$cartCouponCouponTypeEnum_merchant;
    case 'reseller':
      return _$cartCouponCouponTypeEnum_reseller;
    case 'customerReferral':
      return _$cartCouponCouponTypeEnum_customerReferral;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<CartCouponCouponTypeEnum> _$cartCouponCouponTypeEnumValues =
    BuiltSet<CartCouponCouponTypeEnum>(const <CartCouponCouponTypeEnum>[
      _$cartCouponCouponTypeEnum_merchant,
      _$cartCouponCouponTypeEnum_reseller,
      _$cartCouponCouponTypeEnum_customerReferral,
    ]);

Serializer<CartCouponCouponTypeEnum> _$cartCouponCouponTypeEnumSerializer =
    _$CartCouponCouponTypeEnumSerializer();

class _$CartCouponCouponTypeEnumSerializer
    implements PrimitiveSerializer<CartCouponCouponTypeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'merchant': 'merchant',
    'reseller': 'reseller',
    'customerReferral': 'customer_referral',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'merchant': 'merchant',
    'reseller': 'reseller',
    'customer_referral': 'customerReferral',
  };

  @override
  final Iterable<Type> types = const <Type>[CartCouponCouponTypeEnum];
  @override
  final String wireName = 'CartCouponCouponTypeEnum';

  @override
  Object serialize(
    Serializers serializers,
    CartCouponCouponTypeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  CartCouponCouponTypeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => CartCouponCouponTypeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$CartCoupon extends CartCoupon {
  @override
  final String code;
  @override
  final JsonObject? couponId;
  @override
  final CartCouponCouponTypeEnum? couponType;
  @override
  final String createdAt;
  @override
  final String? dateEnd;
  @override
  final String? dateStart;
  @override
  final num discount;
  @override
  final num? discountAmount;
  @override
  final String? discountAmountString;
  @override
  final String discountString;
  @override
  final bool enabled;
  @override
  final bool freeCod;
  @override
  final bool freeShipping;
  @override
  final JsonObject? id;
  @override
  final bool logged;
  @override
  final String name;
  @override
  final num? total;
  @override
  final String type;
  @override
  final int usesCustomer;
  @override
  final int usesTotal;

  factory _$CartCoupon([void Function(CartCouponBuilder)? updates]) =>
      (CartCouponBuilder()..update(updates))._build();

  _$CartCoupon._({
    required this.code,
    this.couponId,
    this.couponType,
    required this.createdAt,
    this.dateEnd,
    this.dateStart,
    required this.discount,
    this.discountAmount,
    this.discountAmountString,
    required this.discountString,
    required this.enabled,
    required this.freeCod,
    required this.freeShipping,
    this.id,
    required this.logged,
    required this.name,
    this.total,
    required this.type,
    required this.usesCustomer,
    required this.usesTotal,
  }) : super._();
  @override
  CartCoupon rebuild(void Function(CartCouponBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CartCouponBuilder toBuilder() => CartCouponBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CartCoupon &&
        code == other.code &&
        couponId == other.couponId &&
        couponType == other.couponType &&
        createdAt == other.createdAt &&
        dateEnd == other.dateEnd &&
        dateStart == other.dateStart &&
        discount == other.discount &&
        discountAmount == other.discountAmount &&
        discountAmountString == other.discountAmountString &&
        discountString == other.discountString &&
        enabled == other.enabled &&
        freeCod == other.freeCod &&
        freeShipping == other.freeShipping &&
        id == other.id &&
        logged == other.logged &&
        name == other.name &&
        total == other.total &&
        type == other.type &&
        usesCustomer == other.usesCustomer &&
        usesTotal == other.usesTotal;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, couponId.hashCode);
    _$hash = $jc(_$hash, couponType.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, dateEnd.hashCode);
    _$hash = $jc(_$hash, dateStart.hashCode);
    _$hash = $jc(_$hash, discount.hashCode);
    _$hash = $jc(_$hash, discountAmount.hashCode);
    _$hash = $jc(_$hash, discountAmountString.hashCode);
    _$hash = $jc(_$hash, discountString.hashCode);
    _$hash = $jc(_$hash, enabled.hashCode);
    _$hash = $jc(_$hash, freeCod.hashCode);
    _$hash = $jc(_$hash, freeShipping.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, logged.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, total.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, usesCustomer.hashCode);
    _$hash = $jc(_$hash, usesTotal.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CartCoupon')
          ..add('code', code)
          ..add('couponId', couponId)
          ..add('couponType', couponType)
          ..add('createdAt', createdAt)
          ..add('dateEnd', dateEnd)
          ..add('dateStart', dateStart)
          ..add('discount', discount)
          ..add('discountAmount', discountAmount)
          ..add('discountAmountString', discountAmountString)
          ..add('discountString', discountString)
          ..add('enabled', enabled)
          ..add('freeCod', freeCod)
          ..add('freeShipping', freeShipping)
          ..add('id', id)
          ..add('logged', logged)
          ..add('name', name)
          ..add('total', total)
          ..add('type', type)
          ..add('usesCustomer', usesCustomer)
          ..add('usesTotal', usesTotal))
        .toString();
  }
}

class CartCouponBuilder implements Builder<CartCoupon, CartCouponBuilder> {
  _$CartCoupon? _$v;

  String? _code;
  String? get code => _$this._code;
  set code(String? code) => _$this._code = code;

  JsonObject? _couponId;
  JsonObject? get couponId => _$this._couponId;
  set couponId(JsonObject? couponId) => _$this._couponId = couponId;

  CartCouponCouponTypeEnum? _couponType;
  CartCouponCouponTypeEnum? get couponType => _$this._couponType;
  set couponType(CartCouponCouponTypeEnum? couponType) =>
      _$this._couponType = couponType;

  String? _createdAt;
  String? get createdAt => _$this._createdAt;
  set createdAt(String? createdAt) => _$this._createdAt = createdAt;

  String? _dateEnd;
  String? get dateEnd => _$this._dateEnd;
  set dateEnd(String? dateEnd) => _$this._dateEnd = dateEnd;

  String? _dateStart;
  String? get dateStart => _$this._dateStart;
  set dateStart(String? dateStart) => _$this._dateStart = dateStart;

  num? _discount;
  num? get discount => _$this._discount;
  set discount(num? discount) => _$this._discount = discount;

  num? _discountAmount;
  num? get discountAmount => _$this._discountAmount;
  set discountAmount(num? discountAmount) =>
      _$this._discountAmount = discountAmount;

  String? _discountAmountString;
  String? get discountAmountString => _$this._discountAmountString;
  set discountAmountString(String? discountAmountString) =>
      _$this._discountAmountString = discountAmountString;

  String? _discountString;
  String? get discountString => _$this._discountString;
  set discountString(String? discountString) =>
      _$this._discountString = discountString;

  bool? _enabled;
  bool? get enabled => _$this._enabled;
  set enabled(bool? enabled) => _$this._enabled = enabled;

  bool? _freeCod;
  bool? get freeCod => _$this._freeCod;
  set freeCod(bool? freeCod) => _$this._freeCod = freeCod;

  bool? _freeShipping;
  bool? get freeShipping => _$this._freeShipping;
  set freeShipping(bool? freeShipping) => _$this._freeShipping = freeShipping;

  JsonObject? _id;
  JsonObject? get id => _$this._id;
  set id(JsonObject? id) => _$this._id = id;

  bool? _logged;
  bool? get logged => _$this._logged;
  set logged(bool? logged) => _$this._logged = logged;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  num? _total;
  num? get total => _$this._total;
  set total(num? total) => _$this._total = total;

  String? _type;
  String? get type => _$this._type;
  set type(String? type) => _$this._type = type;

  int? _usesCustomer;
  int? get usesCustomer => _$this._usesCustomer;
  set usesCustomer(int? usesCustomer) => _$this._usesCustomer = usesCustomer;

  int? _usesTotal;
  int? get usesTotal => _$this._usesTotal;
  set usesTotal(int? usesTotal) => _$this._usesTotal = usesTotal;

  CartCouponBuilder() {
    CartCoupon._defaults(this);
  }

  CartCouponBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _code = $v.code;
      _couponId = $v.couponId;
      _couponType = $v.couponType;
      _createdAt = $v.createdAt;
      _dateEnd = $v.dateEnd;
      _dateStart = $v.dateStart;
      _discount = $v.discount;
      _discountAmount = $v.discountAmount;
      _discountAmountString = $v.discountAmountString;
      _discountString = $v.discountString;
      _enabled = $v.enabled;
      _freeCod = $v.freeCod;
      _freeShipping = $v.freeShipping;
      _id = $v.id;
      _logged = $v.logged;
      _name = $v.name;
      _total = $v.total;
      _type = $v.type;
      _usesCustomer = $v.usesCustomer;
      _usesTotal = $v.usesTotal;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CartCoupon other) {
    _$v = other as _$CartCoupon;
  }

  @override
  void update(void Function(CartCouponBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CartCoupon build() => _build();

  _$CartCoupon _build() {
    final _$result =
        _$v ??
        _$CartCoupon._(
          code: BuiltValueNullFieldError.checkNotNull(
            code,
            r'CartCoupon',
            'code',
          ),
          couponId: couponId,
          couponType: couponType,
          createdAt: BuiltValueNullFieldError.checkNotNull(
            createdAt,
            r'CartCoupon',
            'createdAt',
          ),
          dateEnd: dateEnd,
          dateStart: dateStart,
          discount: BuiltValueNullFieldError.checkNotNull(
            discount,
            r'CartCoupon',
            'discount',
          ),
          discountAmount: discountAmount,
          discountAmountString: discountAmountString,
          discountString: BuiltValueNullFieldError.checkNotNull(
            discountString,
            r'CartCoupon',
            'discountString',
          ),
          enabled: BuiltValueNullFieldError.checkNotNull(
            enabled,
            r'CartCoupon',
            'enabled',
          ),
          freeCod: BuiltValueNullFieldError.checkNotNull(
            freeCod,
            r'CartCoupon',
            'freeCod',
          ),
          freeShipping: BuiltValueNullFieldError.checkNotNull(
            freeShipping,
            r'CartCoupon',
            'freeShipping',
          ),
          id: id,
          logged: BuiltValueNullFieldError.checkNotNull(
            logged,
            r'CartCoupon',
            'logged',
          ),
          name: BuiltValueNullFieldError.checkNotNull(
            name,
            r'CartCoupon',
            'name',
          ),
          total: total,
          type: BuiltValueNullFieldError.checkNotNull(
            type,
            r'CartCoupon',
            'type',
          ),
          usesCustomer: BuiltValueNullFieldError.checkNotNull(
            usesCustomer,
            r'CartCoupon',
            'usesCustomer',
          ),
          usesTotal: BuiltValueNullFieldError.checkNotNull(
            usesTotal,
            r'CartCoupon',
            'usesTotal',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
