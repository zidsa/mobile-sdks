//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'return_request_address.g.dart';

/// The Pickup Address, copied when the request was submitted or edited.
///
/// Properties:
/// * [address1] 
/// * [address2] 
/// * [cityId] 
/// * [cityName] 
/// * [cityNames] 
/// * [countryId] 
@BuiltValue()
abstract class ReturnRequestAddress implements Built<ReturnRequestAddress, ReturnRequestAddressBuilder> {
  @BuiltValueField(wireName: r'address_1')
  String? get address1;

  @BuiltValueField(wireName: r'address_2')
  String? get address2;

  @BuiltValueField(wireName: r'city_id')
  int get cityId;

  @BuiltValueField(wireName: r'city_name')
  String get cityName;

  @BuiltValueField(wireName: r'city_names')
  BuiltMap<String, String> get cityNames;

  @BuiltValueField(wireName: r'country_id')
  int get countryId;

  ReturnRequestAddress._();

  factory ReturnRequestAddress([void updates(ReturnRequestAddressBuilder b)]) = _$ReturnRequestAddress;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ReturnRequestAddressBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ReturnRequestAddress> get serializer => _$ReturnRequestAddressSerializer();
}

class _$ReturnRequestAddressSerializer implements PrimitiveSerializer<ReturnRequestAddress> {
  @override
  final Iterable<Type> types = const [ReturnRequestAddress, _$ReturnRequestAddress];

  @override
  final String wireName = r'ReturnRequestAddress';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ReturnRequestAddress object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'address_1';
    yield object.address1 == null ? null : serializers.serialize(
      object.address1,
      specifiedType: const FullType.nullable(String),
    );
    yield r'address_2';
    yield object.address2 == null ? null : serializers.serialize(
      object.address2,
      specifiedType: const FullType.nullable(String),
    );
    yield r'city_id';
    yield serializers.serialize(
      object.cityId,
      specifiedType: const FullType(int),
    );
    yield r'city_name';
    yield serializers.serialize(
      object.cityName,
      specifiedType: const FullType(String),
    );
    yield r'city_names';
    yield serializers.serialize(
      object.cityNames,
      specifiedType: const FullType(BuiltMap, [FullType(String), FullType(String)]),
    );
    yield r'country_id';
    yield serializers.serialize(
      object.countryId,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ReturnRequestAddress object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ReturnRequestAddressBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'address_1':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.address1 = valueDes;
          break;
        case r'address_2':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.address2 = valueDes;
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
            specifiedType: const FullType(String),
          ) as String;
          result.cityName = valueDes;
          break;
        case r'city_names':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltMap, [FullType(String), FullType(String)]),
          ) as BuiltMap<String, String>;
          result.cityNames.replace(valueDes);
          break;
        case r'country_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.countryId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ReturnRequestAddress deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ReturnRequestAddressBuilder();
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

