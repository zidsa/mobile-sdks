//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'cart_coupon.g.dart';

/// CartCoupon
///
/// Properties:
/// * [code] 
/// * [couponId] 
/// * [couponType] 
/// * [createdAt] 
/// * [dateEnd] 
/// * [dateStart] 
/// * [discount] 
/// * [discountAmount] 
/// * [discountAmountString] 
/// * [discountString] 
/// * [enabled] 
/// * [freeCod] 
/// * [freeShipping] 
/// * [id] 
/// * [logged] 
/// * [name] 
/// * [total] 
/// * [type] 
/// * [usesCustomer] 
/// * [usesTotal] 
@BuiltValue()
abstract class CartCoupon implements Built<CartCoupon, CartCouponBuilder> {
  @BuiltValueField(wireName: r'code')
  String get code;

  @BuiltValueField(wireName: r'coupon_id')
  JsonObject? get couponId;

  @BuiltValueField(wireName: r'coupon_type')
  CartCouponCouponTypeEnum? get couponType;
  // enum couponTypeEnum {  merchant,  reseller,  customer_referral,  };

  @BuiltValueField(wireName: r'created_at')
  String get createdAt;

  @BuiltValueField(wireName: r'date_end')
  String? get dateEnd;

  @BuiltValueField(wireName: r'date_start')
  String? get dateStart;

  @BuiltValueField(wireName: r'discount')
  num get discount;

  @BuiltValueField(wireName: r'discount_amount')
  num? get discountAmount;

  @BuiltValueField(wireName: r'discount_amount_string')
  String? get discountAmountString;

  @BuiltValueField(wireName: r'discount_string')
  String get discountString;

  @BuiltValueField(wireName: r'enabled')
  bool get enabled;

  @BuiltValueField(wireName: r'free_cod')
  bool get freeCod;

  @BuiltValueField(wireName: r'free_shipping')
  bool get freeShipping;

  @BuiltValueField(wireName: r'id')
  JsonObject? get id;

  @BuiltValueField(wireName: r'logged')
  bool get logged;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'total')
  num? get total;

  @BuiltValueField(wireName: r'type')
  String get type;

  @BuiltValueField(wireName: r'uses_customer')
  int get usesCustomer;

  @BuiltValueField(wireName: r'uses_total')
  int get usesTotal;

  CartCoupon._();

  factory CartCoupon([void updates(CartCouponBuilder b)]) = _$CartCoupon;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CartCouponBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CartCoupon> get serializer => _$CartCouponSerializer();
}

class _$CartCouponSerializer implements PrimitiveSerializer<CartCoupon> {
  @override
  final Iterable<Type> types = const [CartCoupon, _$CartCoupon];

  @override
  final String wireName = r'CartCoupon';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CartCoupon object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'code';
    yield serializers.serialize(
      object.code,
      specifiedType: const FullType(String),
    );
    if (object.couponId != null) {
      yield r'coupon_id';
      yield serializers.serialize(
        object.couponId,
        specifiedType: const FullType.nullable(JsonObject),
      );
    }
    if (object.couponType != null) {
      yield r'coupon_type';
      yield serializers.serialize(
        object.couponType,
        specifiedType: const FullType.nullable(CartCouponCouponTypeEnum),
      );
    }
    yield r'created_at';
    yield serializers.serialize(
      object.createdAt,
      specifiedType: const FullType(String),
    );
    if (object.dateEnd != null) {
      yield r'date_end';
      yield serializers.serialize(
        object.dateEnd,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.dateStart != null) {
      yield r'date_start';
      yield serializers.serialize(
        object.dateStart,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'discount';
    yield serializers.serialize(
      object.discount,
      specifiedType: const FullType(num),
    );
    if (object.discountAmount != null) {
      yield r'discount_amount';
      yield serializers.serialize(
        object.discountAmount,
        specifiedType: const FullType.nullable(num),
      );
    }
    if (object.discountAmountString != null) {
      yield r'discount_amount_string';
      yield serializers.serialize(
        object.discountAmountString,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'discount_string';
    yield serializers.serialize(
      object.discountString,
      specifiedType: const FullType(String),
    );
    yield r'enabled';
    yield serializers.serialize(
      object.enabled,
      specifiedType: const FullType(bool),
    );
    yield r'free_cod';
    yield serializers.serialize(
      object.freeCod,
      specifiedType: const FullType(bool),
    );
    yield r'free_shipping';
    yield serializers.serialize(
      object.freeShipping,
      specifiedType: const FullType(bool),
    );
    yield r'id';
    yield object.id == null ? null : serializers.serialize(
      object.id,
      specifiedType: const FullType.nullable(JsonObject),
    );
    yield r'logged';
    yield serializers.serialize(
      object.logged,
      specifiedType: const FullType(bool),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    yield r'total';
    yield object.total == null ? null : serializers.serialize(
      object.total,
      specifiedType: const FullType.nullable(num),
    );
    yield r'type';
    yield serializers.serialize(
      object.type,
      specifiedType: const FullType(String),
    );
    yield r'uses_customer';
    yield serializers.serialize(
      object.usesCustomer,
      specifiedType: const FullType(int),
    );
    yield r'uses_total';
    yield serializers.serialize(
      object.usesTotal,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    CartCoupon object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CartCouponBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.code = valueDes;
          break;
        case r'coupon_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
          result.couponId = valueDes;
          break;
        case r'coupon_type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(CartCouponCouponTypeEnum),
          ) as CartCouponCouponTypeEnum?;
          if (valueDes == null) continue;
          result.couponType = valueDes;
          break;
        case r'created_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.createdAt = valueDes;
          break;
        case r'date_end':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.dateEnd = valueDes;
          break;
        case r'date_start':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.dateStart = valueDes;
          break;
        case r'discount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.discount = valueDes;
          break;
        case r'discount_amount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.discountAmount = valueDes;
          break;
        case r'discount_amount_string':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.discountAmountString = valueDes;
          break;
        case r'discount_string':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.discountString = valueDes;
          break;
        case r'enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.enabled = valueDes;
          break;
        case r'free_cod':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.freeCod = valueDes;
          break;
        case r'free_shipping':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.freeShipping = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
          result.id = valueDes;
          break;
        case r'logged':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.logged = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'total':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.total = valueDes;
          break;
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.type = valueDes;
          break;
        case r'uses_customer':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.usesCustomer = valueDes;
          break;
        case r'uses_total':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.usesTotal = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CartCoupon deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CartCouponBuilder();
    final serializedList = (serialized as Iterable<Object?>).toList();
    final unhandled = <Object?>[];
    _deserializeProperties(
      serializers,
      serialized,
      specifiedType: specifiedType,
      serializedList: serializedList,
      unhandled: unhandled,
      result: result,
    );
    return result.build();
  }
}

class CartCouponCouponTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'merchant')
  static const CartCouponCouponTypeEnum merchant = _$cartCouponCouponTypeEnum_merchant;
  @BuiltValueEnumConst(wireName: r'reseller')
  static const CartCouponCouponTypeEnum reseller = _$cartCouponCouponTypeEnum_reseller;
  @BuiltValueEnumConst(wireName: r'customer_referral')
  static const CartCouponCouponTypeEnum customerReferral = _$cartCouponCouponTypeEnum_customerReferral;

  static Serializer<CartCouponCouponTypeEnum> get serializer => _$cartCouponCouponTypeEnumSerializer;

  const CartCouponCouponTypeEnum._(String name): super(name);

  static BuiltSet<CartCouponCouponTypeEnum> get values => _$cartCouponCouponTypeEnumValues;
  static CartCouponCouponTypeEnum valueOf(String name) => _$cartCouponCouponTypeEnumValueOf(name);
}

