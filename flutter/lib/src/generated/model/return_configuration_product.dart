//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/return_not_returnable_reason.dart';
import 'package:zid_mobile_sdks/src/generated/model/return_product_image.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'return_configuration_product.g.dart';

/// One product the customer can pick for a new Return Request.  ``quantity`` is the most the customer can return, not the ordered quantity. ``unit_price`` is the price paid per unit, after discounts and with VAT, and ``total`` is for the whole ``quantity``; the SDK decides where they show. ``not_returnable_reason`` is null when the product can be returned; ``window_ends_at`` is null when it can't. ``product_image`` is null only when Backend can't load the image.
///
/// Properties:
/// * [isReturnable] 
/// * [name] 
/// * [notReturnableReason] 
/// * [orderProductId] 
/// * [productId] 
/// * [productImage] 
/// * [quantity] 
/// * [total] 
/// * [totalString] 
/// * [unitPrice] 
/// * [unitPriceString] 
/// * [windowEndsAt] 
@BuiltValue()
abstract class ReturnConfigurationProduct implements Built<ReturnConfigurationProduct, ReturnConfigurationProductBuilder> {
  @BuiltValueField(wireName: r'is_returnable')
  bool get isReturnable;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'not_returnable_reason')
  ReturnNotReturnableReason? get notReturnableReason;

  @BuiltValueField(wireName: r'order_product_id')
  int get orderProductId;

  @BuiltValueField(wireName: r'product_id')
  String get productId;

  @BuiltValueField(wireName: r'product_image')
  ReturnProductImage? get productImage;

  @BuiltValueField(wireName: r'quantity')
  int get quantity;

  @BuiltValueField(wireName: r'total')
  num get total;

  @BuiltValueField(wireName: r'total_string')
  String get totalString;

  @BuiltValueField(wireName: r'unit_price')
  num get unitPrice;

  @BuiltValueField(wireName: r'unit_price_string')
  String get unitPriceString;

  @BuiltValueField(wireName: r'window_ends_at')
  DateTime? get windowEndsAt;

  ReturnConfigurationProduct._();

  factory ReturnConfigurationProduct([void updates(ReturnConfigurationProductBuilder b)]) = _$ReturnConfigurationProduct;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ReturnConfigurationProductBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ReturnConfigurationProduct> get serializer => _$ReturnConfigurationProductSerializer();
}

class _$ReturnConfigurationProductSerializer implements PrimitiveSerializer<ReturnConfigurationProduct> {
  @override
  final Iterable<Type> types = const [ReturnConfigurationProduct, _$ReturnConfigurationProduct];

  @override
  final String wireName = r'ReturnConfigurationProduct';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ReturnConfigurationProduct object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'is_returnable';
    yield serializers.serialize(
      object.isReturnable,
      specifiedType: const FullType(bool),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    if (object.notReturnableReason != null) {
      yield r'not_returnable_reason';
      yield serializers.serialize(
        object.notReturnableReason,
        specifiedType: const FullType(ReturnNotReturnableReason),
      );
    }
    yield r'order_product_id';
    yield serializers.serialize(
      object.orderProductId,
      specifiedType: const FullType(int),
    );
    yield r'product_id';
    yield serializers.serialize(
      object.productId,
      specifiedType: const FullType(String),
    );
    if (object.productImage != null) {
      yield r'product_image';
      yield serializers.serialize(
        object.productImage,
        specifiedType: const FullType(ReturnProductImage),
      );
    }
    yield r'quantity';
    yield serializers.serialize(
      object.quantity,
      specifiedType: const FullType(int),
    );
    yield r'total';
    yield serializers.serialize(
      object.total,
      specifiedType: const FullType(num),
    );
    yield r'total_string';
    yield serializers.serialize(
      object.totalString,
      specifiedType: const FullType(String),
    );
    yield r'unit_price';
    yield serializers.serialize(
      object.unitPrice,
      specifiedType: const FullType(num),
    );
    yield r'unit_price_string';
    yield serializers.serialize(
      object.unitPriceString,
      specifiedType: const FullType(String),
    );
    yield r'window_ends_at';
    yield object.windowEndsAt == null ? null : serializers.serialize(
      object.windowEndsAt,
      specifiedType: const FullType.nullable(DateTime),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ReturnConfigurationProduct object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ReturnConfigurationProductBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'is_returnable':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isReturnable = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'not_returnable_reason':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ReturnNotReturnableReason),
          ) as ReturnNotReturnableReason;
          result.notReturnableReason.replace(valueDes);
          break;
        case r'order_product_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.orderProductId = valueDes;
          break;
        case r'product_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.productId = valueDes;
          break;
        case r'product_image':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ReturnProductImage),
          ) as ReturnProductImage;
          result.productImage.replace(valueDes);
          break;
        case r'quantity':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.quantity = valueDes;
          break;
        case r'total':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.total = valueDes;
          break;
        case r'total_string':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.totalString = valueDes;
          break;
        case r'unit_price':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.unitPrice = valueDes;
          break;
        case r'unit_price_string':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.unitPriceString = valueDes;
          break;
        case r'window_ends_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.windowEndsAt = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ReturnConfigurationProduct deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ReturnConfigurationProductBuilder();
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

