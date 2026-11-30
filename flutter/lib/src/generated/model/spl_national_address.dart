//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'spl_national_address.g.dart';

/// SPLNationalAddress
///
/// Properties:
/// * [additionalNumber] 
/// * [address1] 
/// * [address2] 
/// * [addressId] 
/// * [buildingNumber] 
/// * [city] 
/// * [cityEn] 
/// * [cityId] 
/// * [district] 
/// * [districtEn] 
/// * [districtId] 
/// * [latLng] 
/// * [latitude] 
/// * [longitude] 
/// * [postCode] 
/// * [regionId] 
/// * [regionName] 
/// * [regionNameEn] 
/// * [shortAddress] 
/// * [street] 
/// * [streetEn] 
/// * [zidCityId] 
@BuiltValue()
abstract class SPLNationalAddress implements Built<SPLNationalAddress, SPLNationalAddressBuilder> {
  @BuiltValueField(wireName: r'additional_number')
  String? get additionalNumber;

  @BuiltValueField(wireName: r'address1')
  String? get address1;

  @BuiltValueField(wireName: r'address2')
  String? get address2;

  @BuiltValueField(wireName: r'address_id')
  String? get addressId;

  @BuiltValueField(wireName: r'building_number')
  String? get buildingNumber;

  @BuiltValueField(wireName: r'city')
  String? get city;

  @BuiltValueField(wireName: r'city_en')
  String? get cityEn;

  @BuiltValueField(wireName: r'city_id')
  String? get cityId;

  @BuiltValueField(wireName: r'district')
  String? get district;

  @BuiltValueField(wireName: r'district_en')
  String? get districtEn;

  @BuiltValueField(wireName: r'district_id')
  String? get districtId;

  @BuiltValueField(wireName: r'lat_lng')
  String? get latLng;

  @BuiltValueField(wireName: r'latitude')
  String? get latitude;

  @BuiltValueField(wireName: r'longitude')
  String? get longitude;

  @BuiltValueField(wireName: r'post_code')
  String? get postCode;

  @BuiltValueField(wireName: r'region_id')
  String? get regionId;

  @BuiltValueField(wireName: r'region_name')
  String? get regionName;

  @BuiltValueField(wireName: r'region_name_en')
  String? get regionNameEn;

  @BuiltValueField(wireName: r'short_address')
  String? get shortAddress;

  @BuiltValueField(wireName: r'street')
  String? get street;

  @BuiltValueField(wireName: r'street_en')
  String? get streetEn;

  @BuiltValueField(wireName: r'zid_city_id')
  String? get zidCityId;

  SPLNationalAddress._();

  factory SPLNationalAddress([void updates(SPLNationalAddressBuilder b)]) = _$SPLNationalAddress;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SPLNationalAddressBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SPLNationalAddress> get serializer => _$SPLNationalAddressSerializer();
}

class _$SPLNationalAddressSerializer implements PrimitiveSerializer<SPLNationalAddress> {
  @override
  final Iterable<Type> types = const [SPLNationalAddress, _$SPLNationalAddress];

  @override
  final String wireName = r'SPLNationalAddress';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SPLNationalAddress object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'additional_number';
    yield object.additionalNumber == null ? null : serializers.serialize(
      object.additionalNumber,
      specifiedType: const FullType.nullable(String),
    );
    yield r'address1';
    yield object.address1 == null ? null : serializers.serialize(
      object.address1,
      specifiedType: const FullType.nullable(String),
    );
    yield r'address2';
    yield object.address2 == null ? null : serializers.serialize(
      object.address2,
      specifiedType: const FullType.nullable(String),
    );
    yield r'address_id';
    yield object.addressId == null ? null : serializers.serialize(
      object.addressId,
      specifiedType: const FullType.nullable(String),
    );
    yield r'building_number';
    yield object.buildingNumber == null ? null : serializers.serialize(
      object.buildingNumber,
      specifiedType: const FullType.nullable(String),
    );
    yield r'city';
    yield object.city == null ? null : serializers.serialize(
      object.city,
      specifiedType: const FullType.nullable(String),
    );
    yield r'city_en';
    yield object.cityEn == null ? null : serializers.serialize(
      object.cityEn,
      specifiedType: const FullType.nullable(String),
    );
    yield r'city_id';
    yield object.cityId == null ? null : serializers.serialize(
      object.cityId,
      specifiedType: const FullType.nullable(String),
    );
    yield r'district';
    yield object.district == null ? null : serializers.serialize(
      object.district,
      specifiedType: const FullType.nullable(String),
    );
    yield r'district_en';
    yield object.districtEn == null ? null : serializers.serialize(
      object.districtEn,
      specifiedType: const FullType.nullable(String),
    );
    yield r'district_id';
    yield object.districtId == null ? null : serializers.serialize(
      object.districtId,
      specifiedType: const FullType.nullable(String),
    );
    yield r'lat_lng';
    yield object.latLng == null ? null : serializers.serialize(
      object.latLng,
      specifiedType: const FullType.nullable(String),
    );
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
    yield r'post_code';
    yield object.postCode == null ? null : serializers.serialize(
      object.postCode,
      specifiedType: const FullType.nullable(String),
    );
    yield r'region_id';
    yield object.regionId == null ? null : serializers.serialize(
      object.regionId,
      specifiedType: const FullType.nullable(String),
    );
    yield r'region_name';
    yield object.regionName == null ? null : serializers.serialize(
      object.regionName,
      specifiedType: const FullType.nullable(String),
    );
    yield r'region_name_en';
    yield object.regionNameEn == null ? null : serializers.serialize(
      object.regionNameEn,
      specifiedType: const FullType.nullable(String),
    );
    yield r'short_address';
    yield object.shortAddress == null ? null : serializers.serialize(
      object.shortAddress,
      specifiedType: const FullType.nullable(String),
    );
    yield r'street';
    yield object.street == null ? null : serializers.serialize(
      object.street,
      specifiedType: const FullType.nullable(String),
    );
    yield r'street_en';
    yield object.streetEn == null ? null : serializers.serialize(
      object.streetEn,
      specifiedType: const FullType.nullable(String),
    );
    if (object.zidCityId != null) {
      yield r'zid_city_id';
      yield serializers.serialize(
        object.zidCityId,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    SPLNationalAddress object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SPLNationalAddressBuilder result,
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
        case r'address1':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.address1 = valueDes;
          break;
        case r'address2':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.address2 = valueDes;
          break;
        case r'address_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.addressId = valueDes;
          break;
        case r'building_number':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.buildingNumber = valueDes;
          break;
        case r'city':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.city = valueDes;
          break;
        case r'city_en':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.cityEn = valueDes;
          break;
        case r'city_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.cityId = valueDes;
          break;
        case r'district':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.district = valueDes;
          break;
        case r'district_en':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.districtEn = valueDes;
          break;
        case r'district_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.districtId = valueDes;
          break;
        case r'lat_lng':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.latLng = valueDes;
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
        case r'post_code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.postCode = valueDes;
          break;
        case r'region_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.regionId = valueDes;
          break;
        case r'region_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.regionName = valueDes;
          break;
        case r'region_name_en':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.regionNameEn = valueDes;
          break;
        case r'short_address':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.shortAddress = valueDes;
          break;
        case r'street':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.street = valueDes;
          break;
        case r'street_en':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.streetEn = valueDes;
          break;
        case r'zid_city_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.zidCityId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SPLNationalAddress deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SPLNationalAddressBuilder();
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

