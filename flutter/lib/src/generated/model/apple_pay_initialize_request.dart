//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'apple_pay_initialize_request.g.dart';

/// ApplePayInitializeRequest
///
/// Properties:
/// * [requiresShipping] 
@BuiltValue()
abstract class ApplePayInitializeRequest implements Built<ApplePayInitializeRequest, ApplePayInitializeRequestBuilder> {
  @BuiltValueField(wireName: r'requires_shipping')
  bool? get requiresShipping;

  ApplePayInitializeRequest._();

  factory ApplePayInitializeRequest([void updates(ApplePayInitializeRequestBuilder b)]) = _$ApplePayInitializeRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ApplePayInitializeRequestBuilder b) => b
      ..requiresShipping = true;

  @BuiltValueSerializer(custom: true)
  static Serializer<ApplePayInitializeRequest> get serializer => _$ApplePayInitializeRequestSerializer();
}

class _$ApplePayInitializeRequestSerializer implements PrimitiveSerializer<ApplePayInitializeRequest> {
  @override
  final Iterable<Type> types = const [ApplePayInitializeRequest, _$ApplePayInitializeRequest];

  @override
  final String wireName = r'ApplePayInitializeRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ApplePayInitializeRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.requiresShipping != null) {
      yield r'requires_shipping';
      yield serializers.serialize(
        object.requiresShipping,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ApplePayInitializeRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ApplePayInitializeRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'requires_shipping':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.requiresShipping = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ApplePayInitializeRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ApplePayInitializeRequestBuilder();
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

