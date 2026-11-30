//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'quick_checkout_shipping_methods_data.g.dart';

/// QuickCheckoutShippingMethodsData
///
/// Properties:
/// * [shippingMethods] 
@BuiltValue()
abstract class QuickCheckoutShippingMethodsData implements Built<QuickCheckoutShippingMethodsData, QuickCheckoutShippingMethodsDataBuilder> {
  @BuiltValueField(wireName: r'shipping_methods')
  BuiltList<JsonObject?> get shippingMethods;

  QuickCheckoutShippingMethodsData._();

  factory QuickCheckoutShippingMethodsData([void updates(QuickCheckoutShippingMethodsDataBuilder b)]) = _$QuickCheckoutShippingMethodsData;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(QuickCheckoutShippingMethodsDataBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<QuickCheckoutShippingMethodsData> get serializer => _$QuickCheckoutShippingMethodsDataSerializer();
}

class _$QuickCheckoutShippingMethodsDataSerializer implements PrimitiveSerializer<QuickCheckoutShippingMethodsData> {
  @override
  final Iterable<Type> types = const [QuickCheckoutShippingMethodsData, _$QuickCheckoutShippingMethodsData];

  @override
  final String wireName = r'QuickCheckoutShippingMethodsData';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    QuickCheckoutShippingMethodsData object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'shipping_methods';
    yield serializers.serialize(
      object.shippingMethods,
      specifiedType: const FullType(BuiltList, [FullType.nullable(JsonObject)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    QuickCheckoutShippingMethodsData object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required QuickCheckoutShippingMethodsDataBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'shipping_methods':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType.nullable(JsonObject)]),
          ) as BuiltList<JsonObject?>;
          result.shippingMethods.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  QuickCheckoutShippingMethodsData deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = QuickCheckoutShippingMethodsDataBuilder();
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

