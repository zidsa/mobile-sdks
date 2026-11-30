//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'address_meta.g.dart';

/// AddressMeta
///
/// Properties:
/// * [additionalNumber] 
/// * [buildingNumber] 
/// * [cityName] 
/// * [nationalId] 
/// * [postcode] 
@BuiltValue()
abstract class AddressMeta implements Built<AddressMeta, AddressMetaBuilder> {
  @BuiltValueField(wireName: r'additional_number')
  String? get additionalNumber;

  @BuiltValueField(wireName: r'building_number')
  String? get buildingNumber;

  @BuiltValueField(wireName: r'city_name')
  String? get cityName;

  @BuiltValueField(wireName: r'national_id')
  String? get nationalId;

  @BuiltValueField(wireName: r'postcode')
  String? get postcode;

  AddressMeta._();

  factory AddressMeta([void updates(AddressMetaBuilder b)]) = _$AddressMeta;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AddressMetaBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AddressMeta> get serializer => _$AddressMetaSerializer();
}

class _$AddressMetaSerializer implements PrimitiveSerializer<AddressMeta> {
  @override
  final Iterable<Type> types = const [AddressMeta, _$AddressMeta];

  @override
  final String wireName = r'AddressMeta';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AddressMeta object, {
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
    if (object.cityName != null) {
      yield r'city_name';
      yield serializers.serialize(
        object.cityName,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.nationalId != null) {
      yield r'national_id';
      yield serializers.serialize(
        object.nationalId,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.postcode != null) {
      yield r'postcode';
      yield serializers.serialize(
        object.postcode,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    AddressMeta object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AddressMetaBuilder result,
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
        case r'city_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.cityName = valueDes;
          break;
        case r'national_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.nationalId = valueDes;
          break;
        case r'postcode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.postcode = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AddressMeta deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AddressMetaBuilder();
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

