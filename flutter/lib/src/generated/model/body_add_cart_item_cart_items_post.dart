//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:zid_mobile_sdks/src/generated/model/cart_sub_item.dart';
import 'package:zid_mobile_sdks/src/generated/model/custom_option.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'body_add_cart_item_cart_items_post.g.dart';

/// BodyAddCartItemCartItemsPost
///
/// Properties:
/// * [customFields] 
/// * [productId] 
/// * [quantity] 
/// * [shareToken] 
/// * [subItems] 
@BuiltValue()
abstract class BodyAddCartItemCartItemsPost implements Built<BodyAddCartItemCartItemsPost, BodyAddCartItemCartItemsPostBuilder> {
  @BuiltValueField(wireName: r'custom_fields')
  BuiltList<CustomOption>? get customFields;

  @BuiltValueField(wireName: r'product_id')
  String get productId;

  @BuiltValueField(wireName: r'quantity')
  int get quantity;

  @BuiltValueField(wireName: r'share_token')
  String? get shareToken;

  @BuiltValueField(wireName: r'sub_items')
  BuiltList<CartSubItem>? get subItems;

  BodyAddCartItemCartItemsPost._();

  factory BodyAddCartItemCartItemsPost([void updates(BodyAddCartItemCartItemsPostBuilder b)]) = _$BodyAddCartItemCartItemsPost;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BodyAddCartItemCartItemsPostBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BodyAddCartItemCartItemsPost> get serializer => _$BodyAddCartItemCartItemsPostSerializer();
}

class _$BodyAddCartItemCartItemsPostSerializer implements PrimitiveSerializer<BodyAddCartItemCartItemsPost> {
  @override
  final Iterable<Type> types = const [BodyAddCartItemCartItemsPost, _$BodyAddCartItemCartItemsPost];

  @override
  final String wireName = r'BodyAddCartItemCartItemsPost';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BodyAddCartItemCartItemsPost object, {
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
    if (object.shareToken != null) {
      yield r'share_token';
      yield serializers.serialize(
        object.shareToken,
        specifiedType: const FullType.nullable(String),
      );
    }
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
    BodyAddCartItemCartItemsPost object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BodyAddCartItemCartItemsPostBuilder result,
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
        case r'share_token':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.shareToken = valueDes;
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
  BodyAddCartItemCartItemsPost deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BodyAddCartItemCartItemsPostBuilder();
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

