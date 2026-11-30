//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'recipient_address_recipient.g.dart';

/// RecipientAddressRecipient
///
/// Properties:
/// * [name] 
/// * [telephone] 
@BuiltValue()
abstract class RecipientAddressRecipient implements Built<RecipientAddressRecipient, RecipientAddressRecipientBuilder> {
  @BuiltValueField(wireName: r'name')
  String? get name;

  @BuiltValueField(wireName: r'telephone')
  String? get telephone;

  RecipientAddressRecipient._();

  factory RecipientAddressRecipient([void updates(RecipientAddressRecipientBuilder b)]) = _$RecipientAddressRecipient;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RecipientAddressRecipientBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RecipientAddressRecipient> get serializer => _$RecipientAddressRecipientSerializer();
}

class _$RecipientAddressRecipientSerializer implements PrimitiveSerializer<RecipientAddressRecipient> {
  @override
  final Iterable<Type> types = const [RecipientAddressRecipient, _$RecipientAddressRecipient];

  @override
  final String wireName = r'RecipientAddressRecipient';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RecipientAddressRecipient object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.telephone != null) {
      yield r'telephone';
      yield serializers.serialize(
        object.telephone,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    RecipientAddressRecipient object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RecipientAddressRecipientBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.name = valueDes;
          break;
        case r'telephone':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.telephone = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RecipientAddressRecipient deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RecipientAddressRecipientBuilder();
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

