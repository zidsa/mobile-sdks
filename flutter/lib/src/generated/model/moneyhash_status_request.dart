//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'moneyhash_status_request.g.dart';

/// MoneyhashStatusRequest
///
/// Properties:
/// * [loyaltyProgram] 
@BuiltValue()
abstract class MoneyhashStatusRequest implements Built<MoneyhashStatusRequest, MoneyhashStatusRequestBuilder> {
  @BuiltValueField(wireName: r'loyalty_program')
  String get loyaltyProgram;

  MoneyhashStatusRequest._();

  factory MoneyhashStatusRequest([void updates(MoneyhashStatusRequestBuilder b)]) = _$MoneyhashStatusRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(MoneyhashStatusRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<MoneyhashStatusRequest> get serializer => _$MoneyhashStatusRequestSerializer();
}

class _$MoneyhashStatusRequestSerializer implements PrimitiveSerializer<MoneyhashStatusRequest> {
  @override
  final Iterable<Type> types = const [MoneyhashStatusRequest, _$MoneyhashStatusRequest];

  @override
  final String wireName = r'MoneyhashStatusRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    MoneyhashStatusRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'loyalty_program';
    yield serializers.serialize(
      object.loyaltyProgram,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    MoneyhashStatusRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required MoneyhashStatusRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'loyalty_program':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.loyaltyProgram = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  MoneyhashStatusRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = MoneyhashStatusRequestBuilder();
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

