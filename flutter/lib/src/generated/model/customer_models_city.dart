//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'customer_models_city.g.dart';

/// CustomerModelsCity
///
/// Properties:
/// * [arName] 
/// * [enName] 
/// * [id] 
@BuiltValue()
abstract class CustomerModelsCity implements Built<CustomerModelsCity, CustomerModelsCityBuilder> {
  @BuiltValueField(wireName: r'ar_name')
  String get arName;

  @BuiltValueField(wireName: r'en_name')
  String get enName;

  @BuiltValueField(wireName: r'id')
  int get id;

  CustomerModelsCity._();

  factory CustomerModelsCity([void updates(CustomerModelsCityBuilder b)]) = _$CustomerModelsCity;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CustomerModelsCityBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CustomerModelsCity> get serializer => _$CustomerModelsCitySerializer();
}

class _$CustomerModelsCitySerializer implements PrimitiveSerializer<CustomerModelsCity> {
  @override
  final Iterable<Type> types = const [CustomerModelsCity, _$CustomerModelsCity];

  @override
  final String wireName = r'CustomerModelsCity';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CustomerModelsCity object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'ar_name';
    yield serializers.serialize(
      object.arName,
      specifiedType: const FullType(String),
    );
    yield r'en_name';
    yield serializers.serialize(
      object.enName,
      specifiedType: const FullType(String),
    );
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    CustomerModelsCity object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CustomerModelsCityBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'ar_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.arName = valueDes;
          break;
        case r'en_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.enName = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.id = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CustomerModelsCity deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CustomerModelsCityBuilder();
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

