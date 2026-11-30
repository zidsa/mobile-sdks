//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'body_confirm_checkout_cart_checkout_payment_token_confirm_post.g.dart';

/// BodyConfirmCheckoutCartCheckoutPaymentTokenConfirmPost
///
/// Properties:
/// * [customerNotes] 
@BuiltValue()
abstract class BodyConfirmCheckoutCartCheckoutPaymentTokenConfirmPost implements Built<BodyConfirmCheckoutCartCheckoutPaymentTokenConfirmPost, BodyConfirmCheckoutCartCheckoutPaymentTokenConfirmPostBuilder> {
  @BuiltValueField(wireName: r'customer_notes')
  String? get customerNotes;

  BodyConfirmCheckoutCartCheckoutPaymentTokenConfirmPost._();

  factory BodyConfirmCheckoutCartCheckoutPaymentTokenConfirmPost([void updates(BodyConfirmCheckoutCartCheckoutPaymentTokenConfirmPostBuilder b)]) = _$BodyConfirmCheckoutCartCheckoutPaymentTokenConfirmPost;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BodyConfirmCheckoutCartCheckoutPaymentTokenConfirmPostBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BodyConfirmCheckoutCartCheckoutPaymentTokenConfirmPost> get serializer => _$BodyConfirmCheckoutCartCheckoutPaymentTokenConfirmPostSerializer();
}

class _$BodyConfirmCheckoutCartCheckoutPaymentTokenConfirmPostSerializer implements PrimitiveSerializer<BodyConfirmCheckoutCartCheckoutPaymentTokenConfirmPost> {
  @override
  final Iterable<Type> types = const [BodyConfirmCheckoutCartCheckoutPaymentTokenConfirmPost, _$BodyConfirmCheckoutCartCheckoutPaymentTokenConfirmPost];

  @override
  final String wireName = r'BodyConfirmCheckoutCartCheckoutPaymentTokenConfirmPost';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BodyConfirmCheckoutCartCheckoutPaymentTokenConfirmPost object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'customer_notes';
    yield object.customerNotes == null ? null : serializers.serialize(
      object.customerNotes,
      specifiedType: const FullType.nullable(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BodyConfirmCheckoutCartCheckoutPaymentTokenConfirmPost object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BodyConfirmCheckoutCartCheckoutPaymentTokenConfirmPostBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'customer_notes':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.customerNotes = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BodyConfirmCheckoutCartCheckoutPaymentTokenConfirmPost deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BodyConfirmCheckoutCartCheckoutPaymentTokenConfirmPostBuilder();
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

