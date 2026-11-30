//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'consignee_info.g.dart';

/// ConsigneeInfo
///
/// Properties:
/// * [additionalNumber] 
/// * [buildingNumber] 
/// * [cityId] 
/// * [cityName] 
/// * [countryCode] 
/// * [countryId] 
/// * [district] 
/// * [email] 
/// * [isNotifiable] 
/// * [lat] 
/// * [lng] 
/// * [mobile] 
/// * [name] 
/// * [postcode] 
/// * [requiresRecipientAddress] 
/// * [shortAddress] 
/// * [street] 
@BuiltValue()
abstract class ConsigneeInfo implements Built<ConsigneeInfo, ConsigneeInfoBuilder> {
  @BuiltValueField(wireName: r'additional_number')
  String? get additionalNumber;

  @BuiltValueField(wireName: r'building_number')
  String? get buildingNumber;

  @BuiltValueField(wireName: r'city_id')
  int get cityId;

  @BuiltValueField(wireName: r'city_name')
  String? get cityName;

  @BuiltValueField(wireName: r'country_code')
  String get countryCode;

  @BuiltValueField(wireName: r'country_id')
  int get countryId;

  @BuiltValueField(wireName: r'district')
  String? get district;

  @BuiltValueField(wireName: r'email')
  String get email;

  @BuiltValueField(wireName: r'is_notifiable')
  bool? get isNotifiable;

  @BuiltValueField(wireName: r'lat')
  String? get lat;

  @BuiltValueField(wireName: r'lng')
  String? get lng;

  @BuiltValueField(wireName: r'mobile')
  String get mobile;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'postcode')
  String? get postcode;

  @BuiltValueField(wireName: r'requires_recipient_address')
  bool? get requiresRecipientAddress;

  @BuiltValueField(wireName: r'short_address')
  String? get shortAddress;

  @BuiltValueField(wireName: r'street')
  String? get street;

  ConsigneeInfo._();

  factory ConsigneeInfo([void updates(ConsigneeInfoBuilder b)]) = _$ConsigneeInfo;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ConsigneeInfoBuilder b) => b
      ..isNotifiable = false
      ..requiresRecipientAddress = false;

  @BuiltValueSerializer(custom: true)
  static Serializer<ConsigneeInfo> get serializer => _$ConsigneeInfoSerializer();
}

class _$ConsigneeInfoSerializer implements PrimitiveSerializer<ConsigneeInfo> {
  @override
  final Iterable<Type> types = const [ConsigneeInfo, _$ConsigneeInfo];

  @override
  final String wireName = r'ConsigneeInfo';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ConsigneeInfo object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.additionalNumber != null) {
      yield r'additional_number';
      yield serializers.serialize(
        object.additionalNumber,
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
    yield r'city_id';
    yield serializers.serialize(
      object.cityId,
      specifiedType: const FullType(int),
    );
    if (object.cityName != null) {
      yield r'city_name';
      yield serializers.serialize(
        object.cityName,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'country_code';
    yield serializers.serialize(
      object.countryCode,
      specifiedType: const FullType(String),
    );
    yield r'country_id';
    yield serializers.serialize(
      object.countryId,
      specifiedType: const FullType(int),
    );
    if (object.district != null) {
      yield r'district';
      yield serializers.serialize(
        object.district,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'email';
    yield serializers.serialize(
      object.email,
      specifiedType: const FullType(String),
    );
    if (object.isNotifiable != null) {
      yield r'is_notifiable';
      yield serializers.serialize(
        object.isNotifiable,
        specifiedType: const FullType(bool),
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
    if (object.postcode != null) {
      yield r'postcode';
      yield serializers.serialize(
        object.postcode,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.requiresRecipientAddress != null) {
      yield r'requires_recipient_address';
      yield serializers.serialize(
        object.requiresRecipientAddress,
        specifiedType: const FullType(bool),
      );
    }
    if (object.shortAddress != null) {
      yield r'short_address';
      yield serializers.serialize(
        object.shortAddress,
        specifiedType: const FullType.nullable(String),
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
    ConsigneeInfo object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ConsigneeInfoBuilder result,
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
        case r'building_number':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.buildingNumber = valueDes;
          break;
        case r'city_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.cityId = valueDes;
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
        case r'country_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.countryId = valueDes;
          break;
        case r'district':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.district = valueDes;
          break;
        case r'email':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.email = valueDes;
          break;
        case r'is_notifiable':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isNotifiable = valueDes;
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
        case r'postcode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.postcode = valueDes;
          break;
        case r'requires_recipient_address':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.requiresRecipientAddress = valueDes;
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
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ConsigneeInfo deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ConsigneeInfoBuilder();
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

