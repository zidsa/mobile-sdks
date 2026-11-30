//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/checkout_models_city.dart';
import 'package:zid_mobile_sdks/src/generated/model/common_models_country.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'consignee_address.g.dart';

/// ConsigneeAddress
///
/// Properties:
/// * [addressDistrict] 
/// * [addressFormatted] 
/// * [addressLat] 
/// * [addressLng] 
/// * [addressStreet] 
/// * [city] 
/// * [country] 
/// * [email] 
/// * [id] 
/// * [isGiftAddress] 
/// * [meta] 
/// * [mobile] 
/// * [name] 
/// * [shortAddress] 
@BuiltValue()
abstract class ConsigneeAddress implements Built<ConsigneeAddress, ConsigneeAddressBuilder> {
  @BuiltValueField(wireName: r'address_district')
  String get addressDistrict;

  @BuiltValueField(wireName: r'address_formatted')
  String get addressFormatted;

  @BuiltValueField(wireName: r'address_lat')
  String get addressLat;

  @BuiltValueField(wireName: r'address_lng')
  String get addressLng;

  @BuiltValueField(wireName: r'address_street')
  String get addressStreet;

  @BuiltValueField(wireName: r'city')
  CheckoutModelsCity get city;

  @BuiltValueField(wireName: r'country')
  CommonModelsCountry get country;

  @BuiltValueField(wireName: r'email')
  String get email;

  @BuiltValueField(wireName: r'id')
  int? get id;

  @BuiltValueField(wireName: r'is_gift_address')
  bool get isGiftAddress;

  @BuiltValueField(wireName: r'meta')
  JsonObject? get meta;

  @BuiltValueField(wireName: r'mobile')
  String get mobile;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'short_address')
  String? get shortAddress;

  ConsigneeAddress._();

  factory ConsigneeAddress([void updates(ConsigneeAddressBuilder b)]) = _$ConsigneeAddress;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ConsigneeAddressBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ConsigneeAddress> get serializer => _$ConsigneeAddressSerializer();
}

class _$ConsigneeAddressSerializer implements PrimitiveSerializer<ConsigneeAddress> {
  @override
  final Iterable<Type> types = const [ConsigneeAddress, _$ConsigneeAddress];

  @override
  final String wireName = r'ConsigneeAddress';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ConsigneeAddress object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'address_district';
    yield serializers.serialize(
      object.addressDistrict,
      specifiedType: const FullType(String),
    );
    yield r'address_formatted';
    yield serializers.serialize(
      object.addressFormatted,
      specifiedType: const FullType(String),
    );
    yield r'address_lat';
    yield serializers.serialize(
      object.addressLat,
      specifiedType: const FullType(String),
    );
    yield r'address_lng';
    yield serializers.serialize(
      object.addressLng,
      specifiedType: const FullType(String),
    );
    yield r'address_street';
    yield serializers.serialize(
      object.addressStreet,
      specifiedType: const FullType(String),
    );
    yield r'city';
    yield serializers.serialize(
      object.city,
      specifiedType: const FullType(CheckoutModelsCity),
    );
    yield r'country';
    yield serializers.serialize(
      object.country,
      specifiedType: const FullType(CommonModelsCountry),
    );
    yield r'email';
    yield serializers.serialize(
      object.email,
      specifiedType: const FullType(String),
    );
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType.nullable(int),
      );
    }
    yield r'is_gift_address';
    yield serializers.serialize(
      object.isGiftAddress,
      specifiedType: const FullType(bool),
    );
    if (object.meta != null) {
      yield r'meta';
      yield serializers.serialize(
        object.meta,
        specifiedType: const FullType.nullable(JsonObject),
      );
    }
    yield r'mobile';
    yield serializers.serialize(
      object.mobile,
      specifiedType: const FullType(String),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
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
    ConsigneeAddress object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ConsigneeAddressBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'address_district':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.addressDistrict = valueDes;
          break;
        case r'address_formatted':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.addressFormatted = valueDes;
          break;
        case r'address_lat':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.addressLat = valueDes;
          break;
        case r'address_lng':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.addressLng = valueDes;
          break;
        case r'address_street':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.addressStreet = valueDes;
          break;
        case r'city':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(CheckoutModelsCity),
          ) as CheckoutModelsCity;
          result.city.replace(valueDes);
          break;
        case r'country':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(CommonModelsCountry),
          ) as CommonModelsCountry;
          result.country.replace(valueDes);
          break;
        case r'email':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.email = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.id = valueDes;
          break;
        case r'is_gift_address':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isGiftAddress = valueDes;
          break;
        case r'meta':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
          result.meta = valueDes;
          break;
        case r'mobile':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.mobile = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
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
  ConsigneeAddress deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ConsigneeAddressBuilder();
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

