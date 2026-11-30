//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'body_add_to_wishlist_account_wishlists_post.g.dart';

/// BodyAddToWishlistAccountWishlistsPost
///
/// Properties:
/// * [productIds] - List of product IDs to add
@BuiltValue()
abstract class BodyAddToWishlistAccountWishlistsPost implements Built<BodyAddToWishlistAccountWishlistsPost, BodyAddToWishlistAccountWishlistsPostBuilder> {
  /// List of product IDs to add
  @BuiltValueField(wireName: r'product_ids')
  BuiltList<String> get productIds;

  BodyAddToWishlistAccountWishlistsPost._();

  factory BodyAddToWishlistAccountWishlistsPost([void updates(BodyAddToWishlistAccountWishlistsPostBuilder b)]) = _$BodyAddToWishlistAccountWishlistsPost;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BodyAddToWishlistAccountWishlistsPostBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BodyAddToWishlistAccountWishlistsPost> get serializer => _$BodyAddToWishlistAccountWishlistsPostSerializer();
}

class _$BodyAddToWishlistAccountWishlistsPostSerializer implements PrimitiveSerializer<BodyAddToWishlistAccountWishlistsPost> {
  @override
  final Iterable<Type> types = const [BodyAddToWishlistAccountWishlistsPost, _$BodyAddToWishlistAccountWishlistsPost];

  @override
  final String wireName = r'BodyAddToWishlistAccountWishlistsPost';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BodyAddToWishlistAccountWishlistsPost object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'product_ids';
    yield serializers.serialize(
      object.productIds,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BodyAddToWishlistAccountWishlistsPost object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BodyAddToWishlistAccountWishlistsPostBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'product_ids':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.productIds.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BodyAddToWishlistAccountWishlistsPost deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BodyAddToWishlistAccountWishlistsPostBuilder();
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

