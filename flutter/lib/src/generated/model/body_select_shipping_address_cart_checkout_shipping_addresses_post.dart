//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/consignee_info.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'body_select_shipping_address_cart_checkout_shipping_addresses_post.g.dart';

/// BodySelectShippingAddressCartCheckoutShippingAddressesPost
///
/// Properties:
/// * [addressId] 
/// * [alternateConsignee] 
@BuiltValue()
abstract class BodySelectShippingAddressCartCheckoutShippingAddressesPost implements Built<BodySelectShippingAddressCartCheckoutShippingAddressesPost, BodySelectShippingAddressCartCheckoutShippingAddressesPostBuilder> {
  @BuiltValueField(wireName: r'address_id')
  int? get addressId;

  @BuiltValueField(wireName: r'alternate_consignee')
  ConsigneeInfo? get alternateConsignee;

  BodySelectShippingAddressCartCheckoutShippingAddressesPost._();

  factory BodySelectShippingAddressCartCheckoutShippingAddressesPost([void updates(BodySelectShippingAddressCartCheckoutShippingAddressesPostBuilder b)]) = _$BodySelectShippingAddressCartCheckoutShippingAddressesPost;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BodySelectShippingAddressCartCheckoutShippingAddressesPostBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BodySelectShippingAddressCartCheckoutShippingAddressesPost> get serializer => _$BodySelectShippingAddressCartCheckoutShippingAddressesPostSerializer();
}

class _$BodySelectShippingAddressCartCheckoutShippingAddressesPostSerializer implements PrimitiveSerializer<BodySelectShippingAddressCartCheckoutShippingAddressesPost> {
  @override
  final Iterable<Type> types = const [BodySelectShippingAddressCartCheckoutShippingAddressesPost, _$BodySelectShippingAddressCartCheckoutShippingAddressesPost];

  @override
  final String wireName = r'BodySelectShippingAddressCartCheckoutShippingAddressesPost';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BodySelectShippingAddressCartCheckoutShippingAddressesPost object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.addressId != null) {
      yield r'address_id';
      yield serializers.serialize(
        object.addressId,
        specifiedType: const FullType(int),
      );
    }
    if (object.alternateConsignee != null) {
      yield r'alternate_consignee';
      yield serializers.serialize(
        object.alternateConsignee,
        specifiedType: const FullType(ConsigneeInfo),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    BodySelectShippingAddressCartCheckoutShippingAddressesPost object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BodySelectShippingAddressCartCheckoutShippingAddressesPostBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'address_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.addressId = valueDes;
          break;
        case r'alternate_consignee':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ConsigneeInfo),
          ) as ConsigneeInfo;
          result.alternateConsignee.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BodySelectShippingAddressCartCheckoutShippingAddressesPost deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BodySelectShippingAddressCartCheckoutShippingAddressesPostBuilder();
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

