//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'set_guest_shipping_address_request.g.dart';

/// SetGuestShippingAddressRequest
///
/// Properties:
/// * [additionalNumber] 
/// * [addressCityId] 
/// * [addressCountryId] 
/// * [addressDistrict] 
/// * [addressLat] 
/// * [addressLng] 
/// * [addressStreet] 
/// * [buildingNumber] 
/// * [cityName] 
/// * [countryCode] 
/// * [email] 
/// * [mobileNumber] 
/// * [name] 
/// * [postcode] 
/// * [shortAddress] 
@BuiltValue()
abstract class SetGuestShippingAddressRequest implements Built<SetGuestShippingAddressRequest, SetGuestShippingAddressRequestBuilder> {
  @BuiltValueField(wireName: r'additional_number')
  String? get additionalNumber;

  @BuiltValueField(wireName: r'address_city_id')
  int get addressCityId;

  @BuiltValueField(wireName: r'address_country_id')
  int get addressCountryId;

  @BuiltValueField(wireName: r'address_district')
  String get addressDistrict;

  @BuiltValueField(wireName: r'address_lat')
  String? get addressLat;

  @BuiltValueField(wireName: r'address_lng')
  String? get addressLng;

  @BuiltValueField(wireName: r'address_street')
  String? get addressStreet;

  @BuiltValueField(wireName: r'building_number')
  String? get buildingNumber;

  @BuiltValueField(wireName: r'city_name')
  String? get cityName;

  @BuiltValueField(wireName: r'country_code')
  String? get countryCode;

  @BuiltValueField(wireName: r'email')
  String? get email;

  @BuiltValueField(wireName: r'mobile_number')
  String? get mobileNumber;

  @BuiltValueField(wireName: r'name')
  String? get name;

  @BuiltValueField(wireName: r'postcode')
  String? get postcode;

  @BuiltValueField(wireName: r'short_address')
  String? get shortAddress;

  SetGuestShippingAddressRequest._();

  factory SetGuestShippingAddressRequest([void updates(SetGuestShippingAddressRequestBuilder b)]) = _$SetGuestShippingAddressRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SetGuestShippingAddressRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SetGuestShippingAddressRequest> get serializer => _$SetGuestShippingAddressRequestSerializer();
}

class _$SetGuestShippingAddressRequestSerializer implements PrimitiveSerializer<SetGuestShippingAddressRequest> {
  @override
  final Iterable<Type> types = const [SetGuestShippingAddressRequest, _$SetGuestShippingAddressRequest];

  @override
  final String wireName = r'SetGuestShippingAddressRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SetGuestShippingAddressRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.additionalNumber != null) {
      yield r'additional_number';
      yield serializers.serialize(
        object.additionalNumber,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'address_city_id';
    yield serializers.serialize(
      object.addressCityId,
      specifiedType: const FullType(int),
    );
    yield r'address_country_id';
    yield serializers.serialize(
      object.addressCountryId,
      specifiedType: const FullType(int),
    );
    yield r'address_district';
    yield serializers.serialize(
      object.addressDistrict,
      specifiedType: const FullType(String),
    );
    if (object.addressLat != null) {
      yield r'address_lat';
      yield serializers.serialize(
        object.addressLat,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.addressLng != null) {
      yield r'address_lng';
      yield serializers.serialize(
        object.addressLng,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.addressStreet != null) {
      yield r'address_street';
      yield serializers.serialize(
        object.addressStreet,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.buildingNumber != null) {
      yield r'building_number';
      yield serializers.serialize(
        object.buildingNumber,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.cityName != null) {
      yield r'city_name';
      yield serializers.serialize(
        object.cityName,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.countryCode != null) {
      yield r'country_code';
      yield serializers.serialize(
        object.countryCode,
        specifiedType: const FullType(String),
      );
    }
    if (object.email != null) {
      yield r'email';
      yield serializers.serialize(
        object.email,
        specifiedType: const FullType(String),
      );
    }
    if (object.mobileNumber != null) {
      yield r'mobile_number';
      yield serializers.serialize(
        object.mobileNumber,
        specifiedType: const FullType(String),
      );
    }
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType(String),
      );
    }
    if (object.postcode != null) {
      yield r'postcode';
      yield serializers.serialize(
        object.postcode,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.shortAddress != null) {
      yield r'short_address';
      yield serializers.serialize(
        object.shortAddress,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    SetGuestShippingAddressRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SetGuestShippingAddressRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'additional_number':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.additionalNumber = valueDes;
          break;
        case r'address_city_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.addressCityId = valueDes;
          break;
        case r'address_country_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.addressCountryId = valueDes;
          break;
        case r'address_district':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.addressDistrict = valueDes;
          break;
        case r'address_lat':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.addressLat = valueDes;
          break;
        case r'address_lng':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.addressLng = valueDes;
          break;
        case r'address_street':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.addressStreet = valueDes;
          break;
        case r'building_number':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.buildingNumber = valueDes;
          break;
        case r'city_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.cityName = valueDes;
          break;
        case r'country_code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.countryCode = valueDes;
          break;
        case r'email':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.email = valueDes;
          break;
        case r'mobile_number':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.mobileNumber = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'postcode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.postcode = valueDes;
          break;
        case r'short_address':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.shortAddress = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SetGuestShippingAddressRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SetGuestShippingAddressRequestBuilder();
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

