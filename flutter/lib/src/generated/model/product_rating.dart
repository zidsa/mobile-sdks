//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/rating_detail.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'product_rating.g.dart';

/// ProductRating
///
/// Properties:
/// * [n1ratings] 
/// * [n2ratings] 
/// * [n3ratings] 
/// * [n4ratings] 
/// * [n5ratings] 
/// * [average] 
/// * [totalCount] 
@BuiltValue()
abstract class ProductRating implements Built<ProductRating, ProductRatingBuilder> {
  @BuiltValueField(wireName: r'1_ratings')
  RatingDetail? get n1ratings;

  @BuiltValueField(wireName: r'2_ratings')
  RatingDetail? get n2ratings;

  @BuiltValueField(wireName: r'3_ratings')
  RatingDetail? get n3ratings;

  @BuiltValueField(wireName: r'4_ratings')
  RatingDetail? get n4ratings;

  @BuiltValueField(wireName: r'5_ratings')
  RatingDetail? get n5ratings;

  @BuiltValueField(wireName: r'average')
  num get average;

  @BuiltValueField(wireName: r'total_count')
  int get totalCount;

  ProductRating._();

  factory ProductRating([void updates(ProductRatingBuilder b)]) = _$ProductRating;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ProductRatingBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ProductRating> get serializer => _$ProductRatingSerializer();
}

class _$ProductRatingSerializer implements PrimitiveSerializer<ProductRating> {
  @override
  final Iterable<Type> types = const [ProductRating, _$ProductRating];

  @override
  final String wireName = r'ProductRating';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ProductRating object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.n1ratings != null) {
      yield r'1_ratings';
      yield serializers.serialize(
        object.n1ratings,
        specifiedType: const FullType(RatingDetail),
      );
    }
    if (object.n2ratings != null) {
      yield r'2_ratings';
      yield serializers.serialize(
        object.n2ratings,
        specifiedType: const FullType(RatingDetail),
      );
    }
    if (object.n3ratings != null) {
      yield r'3_ratings';
      yield serializers.serialize(
        object.n3ratings,
        specifiedType: const FullType(RatingDetail),
      );
    }
    if (object.n4ratings != null) {
      yield r'4_ratings';
      yield serializers.serialize(
        object.n4ratings,
        specifiedType: const FullType(RatingDetail),
      );
    }
    if (object.n5ratings != null) {
      yield r'5_ratings';
      yield serializers.serialize(
        object.n5ratings,
        specifiedType: const FullType(RatingDetail),
      );
    }
    yield r'average';
    yield serializers.serialize(
      object.average,
      specifiedType: const FullType(num),
    );
    yield r'total_count';
    yield serializers.serialize(
      object.totalCount,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ProductRating object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ProductRatingBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'1_ratings':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(RatingDetail),
          ) as RatingDetail;
          result.n1ratings.replace(valueDes);
          break;
        case r'2_ratings':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(RatingDetail),
          ) as RatingDetail;
          result.n2ratings.replace(valueDes);
          break;
        case r'3_ratings':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(RatingDetail),
          ) as RatingDetail;
          result.n3ratings.replace(valueDes);
          break;
        case r'4_ratings':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(RatingDetail),
          ) as RatingDetail;
          result.n4ratings.replace(valueDes);
          break;
        case r'5_ratings':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(RatingDetail),
          ) as RatingDetail;
          result.n5ratings.replace(valueDes);
          break;
        case r'average':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.average = valueDes;
          break;
        case r'total_count':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.totalCount = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ProductRating deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ProductRatingBuilder();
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

