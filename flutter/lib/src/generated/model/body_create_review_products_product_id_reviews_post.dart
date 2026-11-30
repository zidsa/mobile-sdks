//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'body_create_review_products_product_id_reviews_post.g.dart';

/// BodyCreateReviewProductsProductIdReviewsPost
///
/// Properties:
/// * [comment] 
/// * [images] 
/// * [isAnonymous] 
/// * [orderId] 
/// * [rating] 
@BuiltValue()
abstract class BodyCreateReviewProductsProductIdReviewsPost implements Built<BodyCreateReviewProductsProductIdReviewsPost, BodyCreateReviewProductsProductIdReviewsPostBuilder> {
  @BuiltValueField(wireName: r'comment')
  String? get comment;

  @BuiltValueField(wireName: r'images')
  BuiltList<String>? get images;

  @BuiltValueField(wireName: r'is_anonymous')
  bool? get isAnonymous;

  @BuiltValueField(wireName: r'order_id')
  int? get orderId;

  @BuiltValueField(wireName: r'rating')
  int get rating;

  BodyCreateReviewProductsProductIdReviewsPost._();

  factory BodyCreateReviewProductsProductIdReviewsPost([void updates(BodyCreateReviewProductsProductIdReviewsPostBuilder b)]) = _$BodyCreateReviewProductsProductIdReviewsPost;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BodyCreateReviewProductsProductIdReviewsPostBuilder b) => b
      ..isAnonymous = false;

  @BuiltValueSerializer(custom: true)
  static Serializer<BodyCreateReviewProductsProductIdReviewsPost> get serializer => _$BodyCreateReviewProductsProductIdReviewsPostSerializer();
}

class _$BodyCreateReviewProductsProductIdReviewsPostSerializer implements PrimitiveSerializer<BodyCreateReviewProductsProductIdReviewsPost> {
  @override
  final Iterable<Type> types = const [BodyCreateReviewProductsProductIdReviewsPost, _$BodyCreateReviewProductsProductIdReviewsPost];

  @override
  final String wireName = r'BodyCreateReviewProductsProductIdReviewsPost';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BodyCreateReviewProductsProductIdReviewsPost object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.comment != null) {
      yield r'comment';
      yield serializers.serialize(
        object.comment,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.images != null) {
      yield r'images';
      yield serializers.serialize(
        object.images,
        specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
      );
    }
    if (object.isAnonymous != null) {
      yield r'is_anonymous';
      yield serializers.serialize(
        object.isAnonymous,
        specifiedType: const FullType(bool),
      );
    }
    if (object.orderId != null) {
      yield r'order_id';
      yield serializers.serialize(
        object.orderId,
        specifiedType: const FullType.nullable(int),
      );
    }
    yield r'rating';
    yield serializers.serialize(
      object.rating,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BodyCreateReviewProductsProductIdReviewsPost object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BodyCreateReviewProductsProductIdReviewsPostBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'comment':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.comment = valueDes;
          break;
        case r'images':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.images.replace(valueDes);
          break;
        case r'is_anonymous':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isAnonymous = valueDes;
          break;
        case r'order_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.orderId = valueDes;
          break;
        case r'rating':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.rating = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BodyCreateReviewProductsProductIdReviewsPost deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BodyCreateReviewProductsProductIdReviewsPostBuilder();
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

