//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'recipient_address_city.g.dart';

/// RecipientAddressCity
///
/// Properties:
/// * [id] 
/// * [name] 
@BuiltValue()
abstract class RecipientAddressCity implements Built<RecipientAddressCity, RecipientAddressCityBuilder> {
  @BuiltValueField(wireName: r'id')
  int get id;

  @BuiltValueField(wireName: r'name')
  String? get name;

  RecipientAddressCity._();

  factory RecipientAddressCity([void updates(RecipientAddressCityBuilder b)]) = _$RecipientAddressCity;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RecipientAddressCityBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RecipientAddressCity> get serializer => _$RecipientAddressCitySerializer();
}

class _$RecipientAddressCitySerializer implements PrimitiveSerializer<RecipientAddressCity> {
  @override
  final Iterable<Type> types = const [RecipientAddressCity, _$RecipientAddressCity];

  @override
  final String wireName = r'RecipientAddressCity';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RecipientAddressCity object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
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
    RecipientAddressCity object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RecipientAddressCityBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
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
  RecipientAddressCity deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RecipientAddressCityBuilder();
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

