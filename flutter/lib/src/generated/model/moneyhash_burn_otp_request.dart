//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'moneyhash_burn_otp_request.g.dart';

/// MoneyhashBurnOTPRequest
///
/// Properties:
/// * [otp] 
/// * [usageId] 
@BuiltValue()
abstract class MoneyhashBurnOTPRequest implements Built<MoneyhashBurnOTPRequest, MoneyhashBurnOTPRequestBuilder> {
  @BuiltValueField(wireName: r'otp')
  String get otp;

  @BuiltValueField(wireName: r'usage_id')
  String get usageId;

  MoneyhashBurnOTPRequest._();

  factory MoneyhashBurnOTPRequest([void updates(MoneyhashBurnOTPRequestBuilder b)]) = _$MoneyhashBurnOTPRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(MoneyhashBurnOTPRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<MoneyhashBurnOTPRequest> get serializer => _$MoneyhashBurnOTPRequestSerializer();
}

class _$MoneyhashBurnOTPRequestSerializer implements PrimitiveSerializer<MoneyhashBurnOTPRequest> {
  @override
  final Iterable<Type> types = const [MoneyhashBurnOTPRequest, _$MoneyhashBurnOTPRequest];

  @override
  final String wireName = r'MoneyhashBurnOTPRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    MoneyhashBurnOTPRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'otp';
    yield serializers.serialize(
      object.otp,
      specifiedType: const FullType(String),
    );
    yield r'usage_id';
    yield serializers.serialize(
      object.usageId,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    MoneyhashBurnOTPRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required MoneyhashBurnOTPRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'otp':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.otp = valueDes;
          break;
        case r'usage_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.usageId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  MoneyhashBurnOTPRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = MoneyhashBurnOTPRequestBuilder();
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

