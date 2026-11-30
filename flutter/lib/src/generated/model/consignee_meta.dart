//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'consignee_meta.g.dart';

/// ConsigneeMeta
///
/// Properties:
/// * [additionalNumber] 
/// * [buildingNumber] 
/// * [postcode] 
@BuiltValue()
abstract class ConsigneeMeta implements Built<ConsigneeMeta, ConsigneeMetaBuilder> {
  @BuiltValueField(wireName: r'additional_number')
  String? get additionalNumber;

  @BuiltValueField(wireName: r'building_number')
  String? get buildingNumber;

  @BuiltValueField(wireName: r'postcode')
  String? get postcode;

  ConsigneeMeta._();

  factory ConsigneeMeta([void updates(ConsigneeMetaBuilder b)]) = _$ConsigneeMeta;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ConsigneeMetaBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ConsigneeMeta> get serializer => _$ConsigneeMetaSerializer();
}

class _$ConsigneeMetaSerializer implements PrimitiveSerializer<ConsigneeMeta> {
  @override
  final Iterable<Type> types = const [ConsigneeMeta, _$ConsigneeMeta];

  @override
  final String wireName = r'ConsigneeMeta';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ConsigneeMeta object, {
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
    ConsigneeMeta object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ConsigneeMetaBuilder result,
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
  ConsigneeMeta deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ConsigneeMetaBuilder();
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

