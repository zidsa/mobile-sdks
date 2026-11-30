//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/return_item_decision.dart';
import 'package:built_collection/built_collection.dart';
import 'package:zid_mobile_sdks/src/generated/model/return_product_image.dart';
import 'package:zid_mobile_sdks/src/generated/model/return_request_photo.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'return_request_product.g.dart';

/// A Requested Item.  ``reason_id`` is null for Other, and ``reason_text`` then holds the customer's own text. ``merchant_note`` is the Rejection Reason. The received, not-received and damaged quantities are the inspection detail; each is null until the merchant records what came back.
///
/// Properties:
/// * [damagedQuantity] 
/// * [decision] 
/// * [id] 
/// * [images] 
/// * [merchantNote] 
/// * [name] 
/// * [notReceivedQuantity] 
/// * [orderProductId] 
/// * [productImage] 
/// * [quantity] 
/// * [reasonId] 
/// * [reasonText] 
/// * [receivedQuantity] 
/// * [unitPrice] 
/// * [unitPriceString] 
@BuiltValue()
abstract class ReturnRequestProduct implements Built<ReturnRequestProduct, ReturnRequestProductBuilder> {
  @BuiltValueField(wireName: r'damaged_quantity')
  int? get damagedQuantity;

  @BuiltValueField(wireName: r'decision')
  ReturnItemDecision get decision;

  @BuiltValueField(wireName: r'id')
  int get id;

  @BuiltValueField(wireName: r'images')
  BuiltList<ReturnRequestPhoto> get images;

  @BuiltValueField(wireName: r'merchant_note')
  String? get merchantNote;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'not_received_quantity')
  int? get notReceivedQuantity;

  @BuiltValueField(wireName: r'order_product_id')
  int get orderProductId;

  @BuiltValueField(wireName: r'product_image')
  ReturnProductImage? get productImage;

  @BuiltValueField(wireName: r'quantity')
  int get quantity;

  @BuiltValueField(wireName: r'reason_id')
  String? get reasonId;

  @BuiltValueField(wireName: r'reason_text')
  String get reasonText;

  @BuiltValueField(wireName: r'received_quantity')
  int? get receivedQuantity;

  @BuiltValueField(wireName: r'unit_price')
  num get unitPrice;

  @BuiltValueField(wireName: r'unit_price_string')
  String get unitPriceString;

  ReturnRequestProduct._();

  factory ReturnRequestProduct([void updates(ReturnRequestProductBuilder b)]) = _$ReturnRequestProduct;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ReturnRequestProductBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ReturnRequestProduct> get serializer => _$ReturnRequestProductSerializer();
}

class _$ReturnRequestProductSerializer implements PrimitiveSerializer<ReturnRequestProduct> {
  @override
  final Iterable<Type> types = const [ReturnRequestProduct, _$ReturnRequestProduct];

  @override
  final String wireName = r'ReturnRequestProduct';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ReturnRequestProduct object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'damaged_quantity';
    yield object.damagedQuantity == null ? null : serializers.serialize(
      object.damagedQuantity,
      specifiedType: const FullType.nullable(int),
    );
    yield r'decision';
    yield serializers.serialize(
      object.decision,
      specifiedType: const FullType(ReturnItemDecision),
    );
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(int),
    );
    yield r'images';
    yield serializers.serialize(
      object.images,
      specifiedType: const FullType(BuiltList, [FullType(ReturnRequestPhoto)]),
    );
    yield r'merchant_note';
    yield object.merchantNote == null ? null : serializers.serialize(
      object.merchantNote,
      specifiedType: const FullType.nullable(String),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    yield r'not_received_quantity';
    yield object.notReceivedQuantity == null ? null : serializers.serialize(
      object.notReceivedQuantity,
      specifiedType: const FullType.nullable(int),
    );
    yield r'order_product_id';
    yield serializers.serialize(
      object.orderProductId,
      specifiedType: const FullType(int),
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
    yield r'reason_id';
    yield object.reasonId == null ? null : serializers.serialize(
      object.reasonId,
      specifiedType: const FullType.nullable(String),
    );
    yield r'reason_text';
    yield serializers.serialize(
      object.reasonText,
      specifiedType: const FullType(String),
    );
    yield r'received_quantity';
    yield object.receivedQuantity == null ? null : serializers.serialize(
      object.receivedQuantity,
      specifiedType: const FullType.nullable(int),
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
  }

  @override
  Object serialize(
    Serializers serializers,
    ReturnRequestProduct object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ReturnRequestProductBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'damaged_quantity':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.damagedQuantity = valueDes;
          break;
        case r'decision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ReturnItemDecision),
          ) as ReturnItemDecision;
          result.decision.replace(valueDes);
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.id = valueDes;
          break;
        case r'images':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(ReturnRequestPhoto)]),
          ) as BuiltList<ReturnRequestPhoto>;
          result.images.replace(valueDes);
          break;
        case r'merchant_note':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.merchantNote = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'not_received_quantity':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.notReceivedQuantity = valueDes;
          break;
        case r'order_product_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.orderProductId = valueDes;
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
        case r'reason_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.reasonId = valueDes;
          break;
        case r'reason_text':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.reasonText = valueDes;
          break;
        case r'received_quantity':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.receivedQuantity = valueDes;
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
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ReturnRequestProduct deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ReturnRequestProductBuilder();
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

