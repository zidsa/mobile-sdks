//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'ucp_models_catalog_availability.g.dart';

/// UcpModelsCatalogAvailability
///
/// Properties:
/// * [available] 
/// * [status] 
@BuiltValue()
abstract class UcpModelsCatalogAvailability implements Built<UcpModelsCatalogAvailability, UcpModelsCatalogAvailabilityBuilder> {
  @BuiltValueField(wireName: r'available')
  bool get available;

  @BuiltValueField(wireName: r'status')
  UcpModelsCatalogAvailabilityStatusEnum get status;
  // enum statusEnum {  in_stock,  out_of_stock,  };

  UcpModelsCatalogAvailability._();

  factory UcpModelsCatalogAvailability([void updates(UcpModelsCatalogAvailabilityBuilder b)]) = _$UcpModelsCatalogAvailability;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(UcpModelsCatalogAvailabilityBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<UcpModelsCatalogAvailability> get serializer => _$UcpModelsCatalogAvailabilitySerializer();
}

class _$UcpModelsCatalogAvailabilitySerializer implements PrimitiveSerializer<UcpModelsCatalogAvailability> {
  @override
  final Iterable<Type> types = const [UcpModelsCatalogAvailability, _$UcpModelsCatalogAvailability];

  @override
  final String wireName = r'UcpModelsCatalogAvailability';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    UcpModelsCatalogAvailability object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'available';
    yield serializers.serialize(
      object.available,
      specifiedType: const FullType(bool),
    );
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(UcpModelsCatalogAvailabilityStatusEnum),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    UcpModelsCatalogAvailability object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required UcpModelsCatalogAvailabilityBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'available':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.available = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(UcpModelsCatalogAvailabilityStatusEnum),
          ) as UcpModelsCatalogAvailabilityStatusEnum;
          result.status = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  UcpModelsCatalogAvailability deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = UcpModelsCatalogAvailabilityBuilder();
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

class UcpModelsCatalogAvailabilityStatusEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'in_stock')
  static const UcpModelsCatalogAvailabilityStatusEnum inStock = _$ucpModelsCatalogAvailabilityStatusEnum_inStock;
  @BuiltValueEnumConst(wireName: r'out_of_stock')
  static const UcpModelsCatalogAvailabilityStatusEnum outOfStock = _$ucpModelsCatalogAvailabilityStatusEnum_outOfStock;

  static Serializer<UcpModelsCatalogAvailabilityStatusEnum> get serializer => _$ucpModelsCatalogAvailabilityStatusEnumSerializer;

  const UcpModelsCatalogAvailabilityStatusEnum._(String name): super(name);

  static BuiltSet<UcpModelsCatalogAvailabilityStatusEnum> get values => _$ucpModelsCatalogAvailabilityStatusEnumValues;
  static UcpModelsCatalogAvailabilityStatusEnum valueOf(String name) => _$ucpModelsCatalogAvailabilityStatusEnumValueOf(name);
}

