//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/quick_checkout_shipping_methods_data.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'quick_checkout_shipping_methods_response.g.dart';

/// QuickCheckoutShippingMethodsResponse
///
/// Properties:
/// * [data] 
/// * [status] 
@BuiltValue()
abstract class QuickCheckoutShippingMethodsResponse implements Built<QuickCheckoutShippingMethodsResponse, QuickCheckoutShippingMethodsResponseBuilder> {
  @BuiltValueField(wireName: r'data')
  QuickCheckoutShippingMethodsData get data;

  @BuiltValueField(wireName: r'status')
  String get status;

  QuickCheckoutShippingMethodsResponse._();

  factory QuickCheckoutShippingMethodsResponse([void updates(QuickCheckoutShippingMethodsResponseBuilder b)]) = _$QuickCheckoutShippingMethodsResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(QuickCheckoutShippingMethodsResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<QuickCheckoutShippingMethodsResponse> get serializer => _$QuickCheckoutShippingMethodsResponseSerializer();
}

class _$QuickCheckoutShippingMethodsResponseSerializer implements PrimitiveSerializer<QuickCheckoutShippingMethodsResponse> {
  @override
  final Iterable<Type> types = const [QuickCheckoutShippingMethodsResponse, _$QuickCheckoutShippingMethodsResponse];

  @override
  final String wireName = r'QuickCheckoutShippingMethodsResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    QuickCheckoutShippingMethodsResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(QuickCheckoutShippingMethodsData),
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
    QuickCheckoutShippingMethodsResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required QuickCheckoutShippingMethodsResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(QuickCheckoutShippingMethodsData),
          ) as QuickCheckoutShippingMethodsData;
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
  QuickCheckoutShippingMethodsResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = QuickCheckoutShippingMethodsResponseBuilder();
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

