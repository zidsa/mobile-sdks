//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:zid_mobile_sdks/src/generated/model/cart_sub_item.dart';
import 'package:zid_mobile_sdks/src/generated/model/custom_option.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'apple_pay_buy_now_request.g.dart';

/// ApplePayBuyNowRequest
///
/// Properties:
/// * [customFields] 
/// * [productId] 
/// * [quantity] 
/// * [subItems] 
@BuiltValue()
abstract class ApplePayBuyNowRequest implements Built<ApplePayBuyNowRequest, ApplePayBuyNowRequestBuilder> {
  @BuiltValueField(wireName: r'custom_fields')
  BuiltList<CustomOption>? get customFields;

  @BuiltValueField(wireName: r'product_id')
  String get productId;

  @BuiltValueField(wireName: r'quantity')
  int get quantity;

  @BuiltValueField(wireName: r'sub_items')
  BuiltList<CartSubItem>? get subItems;

  ApplePayBuyNowRequest._();

  factory ApplePayBuyNowRequest([void updates(ApplePayBuyNowRequestBuilder b)]) = _$ApplePayBuyNowRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ApplePayBuyNowRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ApplePayBuyNowRequest> get serializer => _$ApplePayBuyNowRequestSerializer();
}

class _$ApplePayBuyNowRequestSerializer implements PrimitiveSerializer<ApplePayBuyNowRequest> {
  @override
  final Iterable<Type> types = const [ApplePayBuyNowRequest, _$ApplePayBuyNowRequest];

  @override
  final String wireName = r'ApplePayBuyNowRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ApplePayBuyNowRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.customFields != null) {
      yield r'custom_fields';
      yield serializers.serialize(
        object.customFields,
        specifiedType: const FullType.nullable(BuiltList, [FullType(CustomOption)]),
      );
    }
    yield r'product_id';
    yield serializers.serialize(
      object.productId,
      specifiedType: const FullType(String),
    );
    yield r'quantity';
    yield serializers.serialize(
      object.quantity,
      specifiedType: const FullType(int),
    );
    if (object.subItems != null) {
      yield r'sub_items';
      yield serializers.serialize(
        object.subItems,
        specifiedType: const FullType.nullable(BuiltList, [FullType(CartSubItem)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ApplePayBuyNowRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ApplePayBuyNowRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'custom_fields':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(CustomOption)]),
          ) as BuiltList<CustomOption>?;
          if (valueDes == null) continue;
          result.customFields.replace(valueDes);
          break;
        case r'product_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.productId = valueDes;
          break;
        case r'quantity':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.quantity = valueDes;
          break;
        case r'sub_items':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(CartSubItem)]),
          ) as BuiltList<CartSubItem>?;
          if (valueDes == null) continue;
          result.subItems.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ApplePayBuyNowRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ApplePayBuyNowRequestBuilder();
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

