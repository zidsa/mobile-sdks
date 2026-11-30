//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/address_type.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'create_address_request.g.dart';

/// CreateAddressRequest
///
/// Properties:
/// * [addressCityId] 
/// * [addressCountryId] 
/// * [addressDistrict] 
/// * [addressFormatted] 
/// * [addressLat] 
/// * [addressLng] 
/// * [addressName] 
/// * [addressStreet] 
/// * [addressType] 
/// * [isCustomerDefault] 
/// * [isDefault] 
/// * [meta] 
/// * [mobile] 
/// * [name] 
/// * [shortAddress] 
@BuiltValue()
abstract class CreateAddressRequest implements Built<CreateAddressRequest, CreateAddressRequestBuilder> {
  @BuiltValueField(wireName: r'address_city_id')
  int get addressCityId;

  @BuiltValueField(wireName: r'address_country_id')
  int get addressCountryId;

  @BuiltValueField(wireName: r'address_district')
  String get addressDistrict;

  @BuiltValueField(wireName: r'address_formatted')
  String? get addressFormatted;

  @BuiltValueField(wireName: r'address_lat')
  String? get addressLat;

  @BuiltValueField(wireName: r'address_lng')
  String? get addressLng;

  @BuiltValueField(wireName: r'address_name')
  String? get addressName;

  @BuiltValueField(wireName: r'address_street')
  String? get addressStreet;

  @BuiltValueField(wireName: r'address_type')
  AddressType? get addressType;
  // enum addressTypeEnum {  home,  work,  friend,  general,  };

  @BuiltValueField(wireName: r'is_customer_default')
  bool? get isCustomerDefault;

  @BuiltValueField(wireName: r'is_default')
  bool? get isDefault;

  @BuiltValueField(wireName: r'meta')
  JsonObject? get meta;

  @BuiltValueField(wireName: r'mobile')
  String? get mobile;

  @BuiltValueField(wireName: r'name')
  String? get name;

  @BuiltValueField(wireName: r'short_address')
  String? get shortAddress;

  CreateAddressRequest._();

  factory CreateAddressRequest([void updates(CreateAddressRequestBuilder b)]) = _$CreateAddressRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CreateAddressRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CreateAddressRequest> get serializer => _$CreateAddressRequestSerializer();
}

class _$CreateAddressRequestSerializer implements PrimitiveSerializer<CreateAddressRequest> {
  @override
  final Iterable<Type> types = const [CreateAddressRequest, _$CreateAddressRequest];

  @override
  final String wireName = r'CreateAddressRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CreateAddressRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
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
    if (object.addressFormatted != null) {
      yield r'address_formatted';
      yield serializers.serialize(
        object.addressFormatted,
        specifiedType: const FullType.nullable(String),
      );
    }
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
    if (object.addressName != null) {
      yield r'address_name';
      yield serializers.serialize(
        object.addressName,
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
    if (object.addressType != null) {
      yield r'address_type';
      yield serializers.serialize(
        object.addressType,
        specifiedType: const FullType(AddressType),
      );
    }
    if (object.isCustomerDefault != null) {
      yield r'is_customer_default';
      yield serializers.serialize(
        object.isCustomerDefault,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.isDefault != null) {
      yield r'is_default';
      yield serializers.serialize(
        object.isDefault,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.meta != null) {
      yield r'meta';
      yield serializers.serialize(
        object.meta,
        specifiedType: const FullType.nullable(JsonObject),
      );
    }
    if (object.mobile != null) {
      yield r'mobile';
      yield serializers.serialize(
        object.mobile,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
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
    CreateAddressRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CreateAddressRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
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
        case r'address_formatted':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.addressFormatted = valueDes;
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
        case r'address_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.addressName = valueDes;
          break;
        case r'address_street':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.addressStreet = valueDes;
          break;
        case r'address_type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(AddressType),
          ) as AddressType;
          result.addressType = valueDes;
          break;
        case r'is_customer_default':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isCustomerDefault = valueDes;
          break;
        case r'is_default':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isDefault = valueDes;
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
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.mobile = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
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
  CreateAddressRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CreateAddressRequestBuilder();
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

