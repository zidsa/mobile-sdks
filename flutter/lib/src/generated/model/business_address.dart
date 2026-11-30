//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/storefront_models_city.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'business_address.g.dart';

/// BusinessAddress
///
/// Properties:
/// * [additionalPostalCode] 
/// * [buildingNo] 
/// * [city] 
/// * [district] 
/// * [latitude] 
/// * [longitude] 
/// * [nationalAddressCertificate] 
/// * [postalCode] 
/// * [showLocation] 
/// * [street] 
@BuiltValue()
abstract class BusinessAddress implements Built<BusinessAddress, BusinessAddressBuilder> {
  @BuiltValueField(wireName: r'additional_postal_code')
  String? get additionalPostalCode;

  @BuiltValueField(wireName: r'building_no')
  String? get buildingNo;

  @BuiltValueField(wireName: r'city')
  StorefrontModelsCity? get city;

  @BuiltValueField(wireName: r'district')
  String? get district;

  @BuiltValueField(wireName: r'latitude')
  String? get latitude;

  @BuiltValueField(wireName: r'longitude')
  String? get longitude;

  @BuiltValueField(wireName: r'national_address_certificate')
  String? get nationalAddressCertificate;

  @BuiltValueField(wireName: r'postal_code')
  String? get postalCode;

  @BuiltValueField(wireName: r'show_location')
  bool? get showLocation;

  @BuiltValueField(wireName: r'street')
  String? get street;

  BusinessAddress._();

  factory BusinessAddress([void updates(BusinessAddressBuilder b)]) = _$BusinessAddress;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BusinessAddressBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BusinessAddress> get serializer => _$BusinessAddressSerializer();
}

class _$BusinessAddressSerializer implements PrimitiveSerializer<BusinessAddress> {
  @override
  final Iterable<Type> types = const [BusinessAddress, _$BusinessAddress];

  @override
  final String wireName = r'BusinessAddress';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BusinessAddress object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.additionalPostalCode != null) {
      yield r'additional_postal_code';
      yield serializers.serialize(
        object.additionalPostalCode,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.buildingNo != null) {
      yield r'building_no';
      yield serializers.serialize(
        object.buildingNo,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.city != null) {
      yield r'city';
      yield serializers.serialize(
        object.city,
        specifiedType: const FullType(StorefrontModelsCity),
      );
    }
    if (object.district != null) {
      yield r'district';
      yield serializers.serialize(
        object.district,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.latitude != null) {
      yield r'latitude';
      yield serializers.serialize(
        object.latitude,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.longitude != null) {
      yield r'longitude';
      yield serializers.serialize(
        object.longitude,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.nationalAddressCertificate != null) {
      yield r'national_address_certificate';
      yield serializers.serialize(
        object.nationalAddressCertificate,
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
    if (object.showLocation != null) {
      yield r'show_location';
      yield serializers.serialize(
        object.showLocation,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.street != null) {
      yield r'street';
      yield serializers.serialize(
        object.street,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    BusinessAddress object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BusinessAddressBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'additional_postal_code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.additionalPostalCode = valueDes;
          break;
        case r'building_no':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.buildingNo = valueDes;
          break;
        case r'city':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(StorefrontModelsCity),
          ) as StorefrontModelsCity;
          result.city.replace(valueDes);
          break;
        case r'district':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.district = valueDes;
          break;
        case r'latitude':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.latitude = valueDes;
          break;
        case r'longitude':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.longitude = valueDes;
          break;
        case r'national_address_certificate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.nationalAddressCertificate = valueDes;
          break;
        case r'postal_code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.postalCode = valueDes;
          break;
        case r'show_location':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.showLocation = valueDes;
          break;
        case r'street':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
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
  BusinessAddress deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BusinessAddressBuilder();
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

