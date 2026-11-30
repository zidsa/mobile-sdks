//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/recipient_address_recipient.dart';
import 'package:zid_mobile_sdks/src/generated/model/recipient_address_city.dart';
import 'package:zid_mobile_sdks/src/generated/model/recipient_address_store.dart';
import 'package:zid_mobile_sdks/src/generated/model/recipient_address_details.dart';
import 'package:zid_mobile_sdks/src/generated/model/recipient_address_country.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'recipient_address_response.g.dart';

/// RecipientAddressResponse
///
/// Properties:
/// * [address] 
/// * [city] 
/// * [country] 
/// * [recipient] 
/// * [requiresRecipientAddress] 
/// * [store] 
@BuiltValue()
abstract class RecipientAddressResponse implements Built<RecipientAddressResponse, RecipientAddressResponseBuilder> {
  @BuiltValueField(wireName: r'address')
  RecipientAddressDetails get address;

  @BuiltValueField(wireName: r'city')
  RecipientAddressCity get city;

  @BuiltValueField(wireName: r'country')
  RecipientAddressCountry get country;

  @BuiltValueField(wireName: r'recipient')
  RecipientAddressRecipient get recipient;

  @BuiltValueField(wireName: r'requires_recipient_address')
  bool get requiresRecipientAddress;

  @BuiltValueField(wireName: r'store')
  RecipientAddressStore get store;

  RecipientAddressResponse._();

  factory RecipientAddressResponse([void updates(RecipientAddressResponseBuilder b)]) = _$RecipientAddressResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RecipientAddressResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RecipientAddressResponse> get serializer => _$RecipientAddressResponseSerializer();
}

class _$RecipientAddressResponseSerializer implements PrimitiveSerializer<RecipientAddressResponse> {
  @override
  final Iterable<Type> types = const [RecipientAddressResponse, _$RecipientAddressResponse];

  @override
  final String wireName = r'RecipientAddressResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RecipientAddressResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'address';
    yield serializers.serialize(
      object.address,
      specifiedType: const FullType(RecipientAddressDetails),
    );
    yield r'city';
    yield serializers.serialize(
      object.city,
      specifiedType: const FullType(RecipientAddressCity),
    );
    yield r'country';
    yield serializers.serialize(
      object.country,
      specifiedType: const FullType(RecipientAddressCountry),
    );
    yield r'recipient';
    yield serializers.serialize(
      object.recipient,
      specifiedType: const FullType(RecipientAddressRecipient),
    );
    yield r'requires_recipient_address';
    yield serializers.serialize(
      object.requiresRecipientAddress,
      specifiedType: const FullType(bool),
    );
    yield r'store';
    yield serializers.serialize(
      object.store,
      specifiedType: const FullType(RecipientAddressStore),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    RecipientAddressResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RecipientAddressResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'address':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(RecipientAddressDetails),
          ) as RecipientAddressDetails;
          result.address.replace(valueDes);
          break;
        case r'city':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(RecipientAddressCity),
          ) as RecipientAddressCity;
          result.city.replace(valueDes);
          break;
        case r'country':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(RecipientAddressCountry),
          ) as RecipientAddressCountry;
          result.country.replace(valueDes);
          break;
        case r'recipient':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(RecipientAddressRecipient),
          ) as RecipientAddressRecipient;
          result.recipient.replace(valueDes);
          break;
        case r'requires_recipient_address':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.requiresRecipientAddress = valueDes;
          break;
        case r'store':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(RecipientAddressStore),
          ) as RecipientAddressStore;
          result.store.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RecipientAddressResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RecipientAddressResponseBuilder();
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

