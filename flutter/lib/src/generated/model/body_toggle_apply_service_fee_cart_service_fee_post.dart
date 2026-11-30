//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'body_toggle_apply_service_fee_cart_service_fee_post.g.dart';

/// BodyToggleApplyServiceFeeCartServiceFeePost
///
/// Properties:
/// * [applyServiceFee] 
@BuiltValue()
abstract class BodyToggleApplyServiceFeeCartServiceFeePost implements Built<BodyToggleApplyServiceFeeCartServiceFeePost, BodyToggleApplyServiceFeeCartServiceFeePostBuilder> {
  @BuiltValueField(wireName: r'apply_service_fee')
  bool get applyServiceFee;

  BodyToggleApplyServiceFeeCartServiceFeePost._();

  factory BodyToggleApplyServiceFeeCartServiceFeePost([void updates(BodyToggleApplyServiceFeeCartServiceFeePostBuilder b)]) = _$BodyToggleApplyServiceFeeCartServiceFeePost;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BodyToggleApplyServiceFeeCartServiceFeePostBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BodyToggleApplyServiceFeeCartServiceFeePost> get serializer => _$BodyToggleApplyServiceFeeCartServiceFeePostSerializer();
}

class _$BodyToggleApplyServiceFeeCartServiceFeePostSerializer implements PrimitiveSerializer<BodyToggleApplyServiceFeeCartServiceFeePost> {
  @override
  final Iterable<Type> types = const [BodyToggleApplyServiceFeeCartServiceFeePost, _$BodyToggleApplyServiceFeeCartServiceFeePost];

  @override
  final String wireName = r'BodyToggleApplyServiceFeeCartServiceFeePost';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BodyToggleApplyServiceFeeCartServiceFeePost object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'apply_service_fee';
    yield serializers.serialize(
      object.applyServiceFee,
      specifiedType: const FullType(bool),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BodyToggleApplyServiceFeeCartServiceFeePost object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BodyToggleApplyServiceFeeCartServiceFeePostBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'apply_service_fee':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.applyServiceFee = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BodyToggleApplyServiceFeeCartServiceFeePost deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BodyToggleApplyServiceFeeCartServiceFeePostBuilder();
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

