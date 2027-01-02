//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'lead_form_response.g.dart';

/// LeadFormResponse
///
/// Properties:
/// * [success] 
@BuiltValue()
abstract class LeadFormResponse implements Built<LeadFormResponse, LeadFormResponseBuilder> {
  @BuiltValueField(wireName: r'success')
  bool get success;

  LeadFormResponse._();

  factory LeadFormResponse([void updates(LeadFormResponseBuilder b)]) = _$LeadFormResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(LeadFormResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<LeadFormResponse> get serializer => _$LeadFormResponseSerializer();
}

class _$LeadFormResponseSerializer implements PrimitiveSerializer<LeadFormResponse> {
  @override
  final Iterable<Type> types = const [LeadFormResponse, _$LeadFormResponse];

  @override
  final String wireName = r'LeadFormResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    LeadFormResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'success';
    yield serializers.serialize(
      object.success,
      specifiedType: const FullType(bool),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    LeadFormResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required LeadFormResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'success':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.success = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  LeadFormResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = LeadFormResponseBuilder();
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

