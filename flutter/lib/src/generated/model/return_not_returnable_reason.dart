//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'return_not_returnable_reason.g.dart';

/// Why Backend refuses a product; ``name`` is localized display text.  The SDK shows ``name`` as is and never branches on ``code`` (``not_returnable``, ``window_ended`` or ``digital_product`` today).
///
/// Properties:
/// * [code] 
/// * [name] 
@BuiltValue()
abstract class ReturnNotReturnableReason implements Built<ReturnNotReturnableReason, ReturnNotReturnableReasonBuilder> {
  @BuiltValueField(wireName: r'code')
  String get code;

  @BuiltValueField(wireName: r'name')
  String get name;

  ReturnNotReturnableReason._();

  factory ReturnNotReturnableReason([void updates(ReturnNotReturnableReasonBuilder b)]) = _$ReturnNotReturnableReason;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ReturnNotReturnableReasonBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ReturnNotReturnableReason> get serializer => _$ReturnNotReturnableReasonSerializer();
}

class _$ReturnNotReturnableReasonSerializer implements PrimitiveSerializer<ReturnNotReturnableReason> {
  @override
  final Iterable<Type> types = const [ReturnNotReturnableReason, _$ReturnNotReturnableReason];

  @override
  final String wireName = r'ReturnNotReturnableReason';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ReturnNotReturnableReason object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'code';
    yield serializers.serialize(
      object.code,
      specifiedType: const FullType(String),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ReturnNotReturnableReason object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ReturnNotReturnableReasonBuilder result,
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
  ReturnNotReturnableReason deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ReturnNotReturnableReasonBuilder();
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

