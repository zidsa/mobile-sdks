//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'body_add_gift_card_cart_gift_cards_post.g.dart';

/// BodyAddGiftCardCartGiftCardsPost
///
/// Properties:
/// * [cardDesign] 
/// * [cardDesignFile] 
/// * [cardFaceFile] 
/// * [cardProductId] 
/// * [giftMessage] 
/// * [mediaLink] 
/// * [receiverName] 
/// * [recipientCountryCode] 
/// * [recipientMobile] 
/// * [senderName] 
@BuiltValue()
abstract class BodyAddGiftCardCartGiftCardsPost implements Built<BodyAddGiftCardCartGiftCardsPost, BodyAddGiftCardCartGiftCardsPostBuilder> {
  @BuiltValueField(wireName: r'card_design')
  String? get cardDesign;

  @BuiltValueField(wireName: r'card_design_file')
  String? get cardDesignFile;

  @BuiltValueField(wireName: r'card_face_file')
  String? get cardFaceFile;

  @BuiltValueField(wireName: r'card_product_id')
  String? get cardProductId;

  @BuiltValueField(wireName: r'gift_message')
  String? get giftMessage;

  @BuiltValueField(wireName: r'media_link')
  String? get mediaLink;

  @BuiltValueField(wireName: r'receiver_name')
  String? get receiverName;

  @BuiltValueField(wireName: r'recipient_country_code')
  String? get recipientCountryCode;

  @BuiltValueField(wireName: r'recipient_mobile')
  String? get recipientMobile;

  @BuiltValueField(wireName: r'sender_name')
  String? get senderName;

  BodyAddGiftCardCartGiftCardsPost._();

  factory BodyAddGiftCardCartGiftCardsPost([void updates(BodyAddGiftCardCartGiftCardsPostBuilder b)]) = _$BodyAddGiftCardCartGiftCardsPost;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BodyAddGiftCardCartGiftCardsPostBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BodyAddGiftCardCartGiftCardsPost> get serializer => _$BodyAddGiftCardCartGiftCardsPostSerializer();
}

class _$BodyAddGiftCardCartGiftCardsPostSerializer implements PrimitiveSerializer<BodyAddGiftCardCartGiftCardsPost> {
  @override
  final Iterable<Type> types = const [BodyAddGiftCardCartGiftCardsPost, _$BodyAddGiftCardCartGiftCardsPost];

  @override
  final String wireName = r'BodyAddGiftCardCartGiftCardsPost';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BodyAddGiftCardCartGiftCardsPost object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.cardDesign != null) {
      yield r'card_design';
      yield serializers.serialize(
        object.cardDesign,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.cardDesignFile != null) {
      yield r'card_design_file';
      yield serializers.serialize(
        object.cardDesignFile,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.cardFaceFile != null) {
      yield r'card_face_file';
      yield serializers.serialize(
        object.cardFaceFile,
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
    if (object.recipientCountryCode != null) {
      yield r'recipient_country_code';
      yield serializers.serialize(
        object.recipientCountryCode,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.recipientMobile != null) {
      yield r'recipient_mobile';
      yield serializers.serialize(
        object.recipientMobile,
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
    BodyAddGiftCardCartGiftCardsPost object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BodyAddGiftCardCartGiftCardsPostBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'card_design':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.cardDesign = valueDes;
          break;
        case r'card_design_file':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.cardDesignFile = valueDes;
          break;
        case r'card_face_file':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.cardFaceFile = valueDes;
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
        case r'recipient_country_code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.recipientCountryCode = valueDes;
          break;
        case r'recipient_mobile':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.recipientMobile = valueDes;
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
  BodyAddGiftCardCartGiftCardsPost deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BodyAddGiftCardCartGiftCardsPostBuilder();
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

