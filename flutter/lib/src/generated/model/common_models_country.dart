//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'common_models_country.g.dart';

/// CommonModelsCountry
///
/// Properties:
/// * [code] 
/// * [countryCode] 
/// * [currencyCode] 
/// * [flag] 
/// * [id] 
/// * [isoCode2] 
/// * [isoCode3] 
/// * [name] 
@BuiltValue()
abstract class CommonModelsCountry implements Built<CommonModelsCountry, CommonModelsCountryBuilder> {
  @BuiltValueField(wireName: r'code')
  String? get code;

  @BuiltValueField(wireName: r'country_code')
  String? get countryCode;

  @BuiltValueField(wireName: r'currency_code')
  String? get currencyCode;

  @BuiltValueField(wireName: r'flag')
  String? get flag;

  @BuiltValueField(wireName: r'id')
  int? get id;

  @BuiltValueField(wireName: r'iso_code_2')
  String? get isoCode2;

  @BuiltValueField(wireName: r'iso_code_3')
  String? get isoCode3;

  @BuiltValueField(wireName: r'name')
  String? get name;

  CommonModelsCountry._();

  factory CommonModelsCountry([void updates(CommonModelsCountryBuilder b)]) = _$CommonModelsCountry;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CommonModelsCountryBuilder b) => b
      ..code = 'SA'
      ..id = 183
      ..isoCode2 = 'SA'
      ..isoCode3 = 'SAU'
      ..name = 'Saudi Arabia';

  @BuiltValueSerializer(custom: true)
  static Serializer<CommonModelsCountry> get serializer => _$CommonModelsCountrySerializer();
}

class _$CommonModelsCountrySerializer implements PrimitiveSerializer<CommonModelsCountry> {
  @override
  final Iterable<Type> types = const [CommonModelsCountry, _$CommonModelsCountry];

  @override
  final String wireName = r'CommonModelsCountry';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CommonModelsCountry object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.code != null) {
      yield r'code';
      yield serializers.serialize(
        object.code,
        specifiedType: const FullType(String),
      );
    }
    if (object.countryCode != null) {
      yield r'country_code';
      yield serializers.serialize(
        object.countryCode,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.currencyCode != null) {
      yield r'currency_code';
      yield serializers.serialize(
        object.currencyCode,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.flag != null) {
      yield r'flag';
      yield serializers.serialize(
        object.flag,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType(int),
      );
    }
    if (object.isoCode2 != null) {
      yield r'iso_code_2';
      yield serializers.serialize(
        object.isoCode2,
        specifiedType: const FullType(String),
      );
    }
    if (object.isoCode3 != null) {
      yield r'iso_code_3';
      yield serializers.serialize(
        object.isoCode3,
        specifiedType: const FullType(String),
      );
    }
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    CommonModelsCountry object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CommonModelsCountryBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.code = valueDes;
          break;
        case r'country_code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.countryCode = valueDes;
          break;
        case r'currency_code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.currencyCode = valueDes;
          break;
        case r'flag':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.flag = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.id = valueDes;
          break;
        case r'iso_code_2':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.isoCode2 = valueDes;
          break;
        case r'iso_code_3':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.isoCode3 = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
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
  CommonModelsCountry deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CommonModelsCountryBuilder();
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

