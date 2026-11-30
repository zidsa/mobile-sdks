//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/conversion_event_customer.dart';
import 'package:built_collection/built_collection.dart';
import 'package:zid_mobile_sdks/src/generated/model/conversion_event_cart.dart';
import 'package:zid_mobile_sdks/src/generated/model/event_type.dart';
import 'package:zid_mobile_sdks/src/generated/model/conversion_event_order.dart';
import 'package:zid_mobile_sdks/src/generated/model/conversion_event_product.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'body_create_event_events_post.g.dart';

/// BodyCreateEventEventsPost
///
/// Properties:
/// * [cart] 
/// * [clickId] 
/// * [customer] 
/// * [eventId] 
/// * [eventType] 
/// * [extraProps] 
/// * [order] 
/// * [product] 
/// * [url] 
@BuiltValue()
abstract class BodyCreateEventEventsPost implements Built<BodyCreateEventEventsPost, BodyCreateEventEventsPostBuilder> {
  @BuiltValueField(wireName: r'cart')
  ConversionEventCart? get cart;

  @BuiltValueField(wireName: r'click_id')
  String? get clickId;

  @BuiltValueField(wireName: r'customer')
  ConversionEventCustomer? get customer;

  @BuiltValueField(wireName: r'event_id')
  JsonObject? get eventId;

  @BuiltValueField(wireName: r'event_type')
  EventType get eventType;
  // enum eventTypeEnum {  page_view,  view_content,  api_call,  user_action,  add_to_cart,  initiate_checkout,  purchase,  signup,  login,  search,  click,  conversion,  add_payment_info,  };

  @BuiltValueField(wireName: r'extra_props')
  BuiltMap<String, JsonObject?>? get extraProps;

  @BuiltValueField(wireName: r'order')
  ConversionEventOrder? get order;

  @BuiltValueField(wireName: r'product')
  ConversionEventProduct? get product;

  @BuiltValueField(wireName: r'url')
  String get url;

  BodyCreateEventEventsPost._();

  factory BodyCreateEventEventsPost([void updates(BodyCreateEventEventsPostBuilder b)]) = _$BodyCreateEventEventsPost;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BodyCreateEventEventsPostBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BodyCreateEventEventsPost> get serializer => _$BodyCreateEventEventsPostSerializer();
}

class _$BodyCreateEventEventsPostSerializer implements PrimitiveSerializer<BodyCreateEventEventsPost> {
  @override
  final Iterable<Type> types = const [BodyCreateEventEventsPost, _$BodyCreateEventEventsPost];

  @override
  final String wireName = r'BodyCreateEventEventsPost';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BodyCreateEventEventsPost object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.cart != null) {
      yield r'cart';
      yield serializers.serialize(
        object.cart,
        specifiedType: const FullType(ConversionEventCart),
      );
    }
    if (object.clickId != null) {
      yield r'click_id';
      yield serializers.serialize(
        object.clickId,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.customer != null) {
      yield r'customer';
      yield serializers.serialize(
        object.customer,
        specifiedType: const FullType(ConversionEventCustomer),
      );
    }
    yield r'event_id';
    yield object.eventId == null ? null : serializers.serialize(
      object.eventId,
      specifiedType: const FullType.nullable(JsonObject),
    );
    yield r'event_type';
    yield serializers.serialize(
      object.eventType,
      specifiedType: const FullType(EventType),
    );
    if (object.extraProps != null) {
      yield r'extra_props';
      yield serializers.serialize(
        object.extraProps,
        specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
      );
    }
    if (object.order != null) {
      yield r'order';
      yield serializers.serialize(
        object.order,
        specifiedType: const FullType(ConversionEventOrder),
      );
    }
    if (object.product != null) {
      yield r'product';
      yield serializers.serialize(
        object.product,
        specifiedType: const FullType(ConversionEventProduct),
      );
    }
    yield r'url';
    yield serializers.serialize(
      object.url,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BodyCreateEventEventsPost object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BodyCreateEventEventsPostBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'cart':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ConversionEventCart),
          ) as ConversionEventCart;
          result.cart.replace(valueDes);
          break;
        case r'click_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.clickId = valueDes;
          break;
        case r'customer':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ConversionEventCustomer),
          ) as ConversionEventCustomer;
          result.customer.replace(valueDes);
          break;
        case r'event_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
          result.eventId = valueDes;
          break;
        case r'event_type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(EventType),
          ) as EventType;
          result.eventType = valueDes;
          break;
        case r'extra_props':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>?;
          if (valueDes == null) continue;
          result.extraProps.replace(valueDes);
          break;
        case r'order':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ConversionEventOrder),
          ) as ConversionEventOrder;
          result.order.replace(valueDes);
          break;
        case r'product':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ConversionEventProduct),
          ) as ConversionEventProduct;
          result.product.replace(valueDes);
          break;
        case r'url':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.url = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BodyCreateEventEventsPost deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BodyCreateEventEventsPostBuilder();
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

