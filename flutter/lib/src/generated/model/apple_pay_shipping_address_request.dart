//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'apple_pay_shipping_address_request.g.dart';

/// ApplePayShippingAddressRequest
///
/// Properties:
/// * [cityName] 
/// * [countryIso] 
/// * [district] 
/// * [lat] 
/// * [lng] 
/// * [postalCode] 
/// * [street] 
@BuiltValue()
abstract class ApplePayShippingAddressRequest implements Built<ApplePayShippingAddressRequest, ApplePayShippingAddressRequestBuilder> {
  @BuiltValueField(wireName: r'city_name')
  String get cityName;

  @BuiltValueField(wireName: r'country_iso')
  String? get countryIso;

  @BuiltValueField(wireName: r'district')
  String? get district;

  @BuiltValueField(wireName: r'lat')
  String? get lat;

  @BuiltValueField(wireName: r'lng')
  String? get lng;

  @BuiltValueField(wireName: r'postal_code')
  String? get postalCode;

  @BuiltValueField(wireName: r'street')
  String get street;

  ApplePayShippingAddressRequest._();

  factory ApplePayShippingAddressRequest([void updates(ApplePayShippingAddressRequestBuilder b)]) = _$ApplePayShippingAddressRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ApplePayShippingAddressRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ApplePayShippingAddressRequest> get serializer => _$ApplePayShippingAddressRequestSerializer();
}

class _$ApplePayShippingAddressRequestSerializer implements PrimitiveSerializer<ApplePayShippingAddressRequest> {
  @override
  final Iterable<Type> types = const [ApplePayShippingAddressRequest, _$ApplePayShippingAddressRequest];

  @override
  final String wireName = r'ApplePayShippingAddressRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ApplePayShippingAddressRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'city_name';
    yield serializers.serialize(
      object.cityName,
      specifiedType: const FullType(String),
    );
    if (object.countryIso != null) {
      yield r'country_iso';
      yield serializers.serialize(
        object.countryIso,
        specifiedType: const FullType(String),
      );
    }
    if (object.district != null) {
      yield r'district';
      yield serializers.serialize(
        object.district,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.lat != null) {
      yield r'lat';
      yield serializers.serialize(
        object.lat,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.lng != null) {
      yield r'lng';
      yield serializers.serialize(
        object.lng,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.postalCode != null) {
      yield r'postal_code';
      yield serializers.serialize(
        object.postalCode,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'street';
    yield serializers.serialize(
      object.street,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ApplePayShippingAddressRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ApplePayShippingAddressRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'city_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.cityName = valueDes;
          break;
        case r'country_iso':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.countryIso = valueDes;
          break;
        case r'district':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.district = valueDes;
          break;
        case r'lat':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.lat = valueDes;
          break;
        case r'lng':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.lng = valueDes;
          break;
        case r'postal_code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.postalCode = valueDes;
          break;
        case r'street':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.street = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ApplePayShippingAddressRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ApplePayShippingAddressRequestBuilder();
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

