//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'body_update_review_products_product_id_reviews_review_id_patch.g.dart';

/// BodyUpdateReviewProductsProductIdReviewsReviewIdPatch
///
/// Properties:
/// * [appendExtraImages] - when set to false, uploaded images will override existing ones
/// * [comment] 
/// * [deletedImages] 
/// * [images] 
/// * [isAnonymous] 
/// * [rating] 
@BuiltValue()
abstract class BodyUpdateReviewProductsProductIdReviewsReviewIdPatch implements Built<BodyUpdateReviewProductsProductIdReviewsReviewIdPatch, BodyUpdateReviewProductsProductIdReviewsReviewIdPatchBuilder> {
  /// when set to false, uploaded images will override existing ones
  @BuiltValueField(wireName: r'append_extra_images')
  bool? get appendExtraImages;

  @BuiltValueField(wireName: r'comment')
  String? get comment;

  @BuiltValueField(wireName: r'deleted_images')
  BuiltList<String>? get deletedImages;

  @BuiltValueField(wireName: r'images')
  BuiltList<String>? get images;

  @BuiltValueField(wireName: r'is_anonymous')
  bool? get isAnonymous;

  @BuiltValueField(wireName: r'rating')
  int get rating;

  BodyUpdateReviewProductsProductIdReviewsReviewIdPatch._();

  factory BodyUpdateReviewProductsProductIdReviewsReviewIdPatch([void updates(BodyUpdateReviewProductsProductIdReviewsReviewIdPatchBuilder b)]) = _$BodyUpdateReviewProductsProductIdReviewsReviewIdPatch;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BodyUpdateReviewProductsProductIdReviewsReviewIdPatchBuilder b) => b
      ..appendExtraImages = true
      ..isAnonymous = false;

  @BuiltValueSerializer(custom: true)
  static Serializer<BodyUpdateReviewProductsProductIdReviewsReviewIdPatch> get serializer => _$BodyUpdateReviewProductsProductIdReviewsReviewIdPatchSerializer();
}

class _$BodyUpdateReviewProductsProductIdReviewsReviewIdPatchSerializer implements PrimitiveSerializer<BodyUpdateReviewProductsProductIdReviewsReviewIdPatch> {
  @override
  final Iterable<Type> types = const [BodyUpdateReviewProductsProductIdReviewsReviewIdPatch, _$BodyUpdateReviewProductsProductIdReviewsReviewIdPatch];

  @override
  final String wireName = r'BodyUpdateReviewProductsProductIdReviewsReviewIdPatch';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BodyUpdateReviewProductsProductIdReviewsReviewIdPatch object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.appendExtraImages != null) {
      yield r'append_extra_images';
      yield serializers.serialize(
        object.appendExtraImages,
        specifiedType: const FullType(bool),
      );
    }
    if (object.comment != null) {
      yield r'comment';
      yield serializers.serialize(
        object.comment,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.deletedImages != null) {
      yield r'deleted_images';
      yield serializers.serialize(
        object.deletedImages,
        specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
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
    yield r'rating';
    yield serializers.serialize(
      object.rating,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BodyUpdateReviewProductsProductIdReviewsReviewIdPatch object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BodyUpdateReviewProductsProductIdReviewsReviewIdPatchBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'append_extra_images':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.appendExtraImages = valueDes;
          break;
        case r'comment':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.comment = valueDes;
          break;
        case r'deleted_images':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.deletedImages.replace(valueDes);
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
  BodyUpdateReviewProductsProductIdReviewsReviewIdPatch deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BodyUpdateReviewProductsProductIdReviewsReviewIdPatchBuilder();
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

