//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'checkout_models_city.g.dart';

/// CheckoutModelsCity
///
/// Properties:
/// * [arName] 
/// * [enName] 
/// * [id] 
/// * [name] 
@BuiltValue()
abstract class CheckoutModelsCity implements Built<CheckoutModelsCity, CheckoutModelsCityBuilder> {
  @BuiltValueField(wireName: r'ar_name')
  String? get arName;

  @BuiltValueField(wireName: r'en_name')
  String? get enName;

  @BuiltValueField(wireName: r'id')
  int get id;

  @BuiltValueField(wireName: r'name')
  String? get name;

  CheckoutModelsCity._();

  factory CheckoutModelsCity([void updates(CheckoutModelsCityBuilder b)]) = _$CheckoutModelsCity;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CheckoutModelsCityBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CheckoutModelsCity> get serializer => _$CheckoutModelsCitySerializer();
}

class _$CheckoutModelsCitySerializer implements PrimitiveSerializer<CheckoutModelsCity> {
  @override
  final Iterable<Type> types = const [CheckoutModelsCity, _$CheckoutModelsCity];

  @override
  final String wireName = r'CheckoutModelsCity';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CheckoutModelsCity object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.arName != null) {
      yield r'ar_name';
      yield serializers.serialize(
        object.arName,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.enName != null) {
      yield r'en_name';
      yield serializers.serialize(
        object.enName,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(int),
    );
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    CheckoutModelsCity object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CheckoutModelsCityBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'ar_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.arName = valueDes;
          break;
        case r'en_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.enName = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.id = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.name = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CheckoutModelsCity deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CheckoutModelsCityBuilder();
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

