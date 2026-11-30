//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'body_apply_loyalty_points_cart_loyalty_redemptions_post.g.dart';

/// BodyApplyLoyaltyPointsCartLoyaltyRedemptionsPost
///
/// Properties:
/// * [methodIds] 
@BuiltValue()
abstract class BodyApplyLoyaltyPointsCartLoyaltyRedemptionsPost implements Built<BodyApplyLoyaltyPointsCartLoyaltyRedemptionsPost, BodyApplyLoyaltyPointsCartLoyaltyRedemptionsPostBuilder> {
  @BuiltValueField(wireName: r'method_ids')
  BuiltList<String> get methodIds;

  BodyApplyLoyaltyPointsCartLoyaltyRedemptionsPost._();

  factory BodyApplyLoyaltyPointsCartLoyaltyRedemptionsPost([void updates(BodyApplyLoyaltyPointsCartLoyaltyRedemptionsPostBuilder b)]) = _$BodyApplyLoyaltyPointsCartLoyaltyRedemptionsPost;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BodyApplyLoyaltyPointsCartLoyaltyRedemptionsPostBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BodyApplyLoyaltyPointsCartLoyaltyRedemptionsPost> get serializer => _$BodyApplyLoyaltyPointsCartLoyaltyRedemptionsPostSerializer();
}

class _$BodyApplyLoyaltyPointsCartLoyaltyRedemptionsPostSerializer implements PrimitiveSerializer<BodyApplyLoyaltyPointsCartLoyaltyRedemptionsPost> {
  @override
  final Iterable<Type> types = const [BodyApplyLoyaltyPointsCartLoyaltyRedemptionsPost, _$BodyApplyLoyaltyPointsCartLoyaltyRedemptionsPost];

  @override
  final String wireName = r'BodyApplyLoyaltyPointsCartLoyaltyRedemptionsPost';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BodyApplyLoyaltyPointsCartLoyaltyRedemptionsPost object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'method_ids';
    yield serializers.serialize(
      object.methodIds,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BodyApplyLoyaltyPointsCartLoyaltyRedemptionsPost object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BodyApplyLoyaltyPointsCartLoyaltyRedemptionsPostBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'method_ids':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.methodIds.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BodyApplyLoyaltyPointsCartLoyaltyRedemptionsPost deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BodyApplyLoyaltyPointsCartLoyaltyRedemptionsPostBuilder();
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

