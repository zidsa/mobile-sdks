//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/quick_checkout_verify_cart_data.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'quick_checkout_verify_cart_response.g.dart';

/// QuickCheckoutVerifyCartResponse
///
/// Properties:
/// * [data] 
/// * [status] 
@BuiltValue()
abstract class QuickCheckoutVerifyCartResponse implements Built<QuickCheckoutVerifyCartResponse, QuickCheckoutVerifyCartResponseBuilder> {
  @BuiltValueField(wireName: r'data')
  QuickCheckoutVerifyCartData get data;

  @BuiltValueField(wireName: r'status')
  String get status;

  QuickCheckoutVerifyCartResponse._();

  factory QuickCheckoutVerifyCartResponse([void updates(QuickCheckoutVerifyCartResponseBuilder b)]) = _$QuickCheckoutVerifyCartResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(QuickCheckoutVerifyCartResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<QuickCheckoutVerifyCartResponse> get serializer => _$QuickCheckoutVerifyCartResponseSerializer();
}

class _$QuickCheckoutVerifyCartResponseSerializer implements PrimitiveSerializer<QuickCheckoutVerifyCartResponse> {
  @override
  final Iterable<Type> types = const [QuickCheckoutVerifyCartResponse, _$QuickCheckoutVerifyCartResponse];

  @override
  final String wireName = r'QuickCheckoutVerifyCartResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    QuickCheckoutVerifyCartResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(QuickCheckoutVerifyCartData),
    );
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    QuickCheckoutVerifyCartResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required QuickCheckoutVerifyCartResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(QuickCheckoutVerifyCartData),
          ) as QuickCheckoutVerifyCartData;
          result.data.replace(valueDes);
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.status = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  QuickCheckoutVerifyCartResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = QuickCheckoutVerifyCartResponseBuilder();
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

