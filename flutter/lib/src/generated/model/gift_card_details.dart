//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'gift_card_details.g.dart';

/// GiftCardDetails
///
/// Properties:
/// * [cardCartProductId] 
/// * [cardDesign] 
/// * [cardProductId] 
/// * [giftMessage] 
/// * [mediaLink] 
/// * [receiverName] 
/// * [senderName] 
@BuiltValue()
abstract class GiftCardDetails implements Built<GiftCardDetails, GiftCardDetailsBuilder> {
  @BuiltValueField(wireName: r'card_cart_product_id')
  String? get cardCartProductId;

  @BuiltValueField(wireName: r'card_design')
  String? get cardDesign;

  @BuiltValueField(wireName: r'card_product_id')
  String? get cardProductId;

  @BuiltValueField(wireName: r'gift_message')
  String? get giftMessage;

  @BuiltValueField(wireName: r'media_link')
  String? get mediaLink;

  @BuiltValueField(wireName: r'receiver_name')
  String? get receiverName;

  @BuiltValueField(wireName: r'sender_name')
  String? get senderName;

  GiftCardDetails._();

  factory GiftCardDetails([void updates(GiftCardDetailsBuilder b)]) = _$GiftCardDetails;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(GiftCardDetailsBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<GiftCardDetails> get serializer => _$GiftCardDetailsSerializer();
}

class _$GiftCardDetailsSerializer implements PrimitiveSerializer<GiftCardDetails> {
  @override
  final Iterable<Type> types = const [GiftCardDetails, _$GiftCardDetails];

  @override
  final String wireName = r'GiftCardDetails';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    GiftCardDetails object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.cardCartProductId != null) {
      yield r'card_cart_product_id';
      yield serializers.serialize(
        object.cardCartProductId,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.cardDesign != null) {
      yield r'card_design';
      yield serializers.serialize(
        object.cardDesign,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.cardProductId != null) {
      yield r'card_product_id';
      yield serializers.serialize(
        object.cardProductId,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.giftMessage != null) {
      yield r'gift_message';
      yield serializers.serialize(
        object.giftMessage,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.mediaLink != null) {
      yield r'media_link';
      yield serializers.serialize(
        object.mediaLink,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.receiverName != null) {
      yield r'receiver_name';
      yield serializers.serialize(
        object.receiverName,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.senderName != null) {
      yield r'sender_name';
      yield serializers.serialize(
        object.senderName,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    GiftCardDetails object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required GiftCardDetailsBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'card_cart_product_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.cardCartProductId = valueDes;
          break;
        case r'card_design':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.cardDesign = valueDes;
          break;
        case r'card_product_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.cardProductId = valueDes;
          break;
        case r'gift_message':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.giftMessage = valueDes;
          break;
        case r'media_link':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.mediaLink = valueDes;
          break;
        case r'receiver_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.receiverName = valueDes;
          break;
        case r'sender_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.senderName = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  GiftCardDetails deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GiftCardDetailsBuilder();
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

