//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:zid_mobile_sdks/src/generated/model/conversion_event_product.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'conversion_event_cart.g.dart';

/// ConversionEventCart
///
/// Properties:
/// * [currency] 
/// * [id] 
/// * [products] 
/// * [totalValue] 
@BuiltValue()
abstract class ConversionEventCart implements Built<ConversionEventCart, ConversionEventCartBuilder> {
  @BuiltValueField(wireName: r'currency')
  String? get currency;

  @BuiltValueField(wireName: r'id')
  JsonObject? get id;

  @BuiltValueField(wireName: r'products')
  BuiltList<ConversionEventProduct>? get products;

  @BuiltValueField(wireName: r'total_value')
  num? get totalValue;

  ConversionEventCart._();

  factory ConversionEventCart([void updates(ConversionEventCartBuilder b)]) = _$ConversionEventCart;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ConversionEventCartBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ConversionEventCart> get serializer => _$ConversionEventCartSerializer();
}

class _$ConversionEventCartSerializer implements PrimitiveSerializer<ConversionEventCart> {
  @override
  final Iterable<Type> types = const [ConversionEventCart, _$ConversionEventCart];

  @override
  final String wireName = r'ConversionEventCart';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ConversionEventCart object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.currency != null) {
      yield r'currency';
      yield serializers.serialize(
        object.currency,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType.nullable(JsonObject),
      );
    }
    if (object.products != null) {
      yield r'products';
      yield serializers.serialize(
        object.products,
        specifiedType: const FullType.nullable(BuiltList, [FullType(ConversionEventProduct)]),
      );
    }
    if (object.totalValue != null) {
      yield r'total_value';
      yield serializers.serialize(
        object.totalValue,
        specifiedType: const FullType.nullable(num),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ConversionEventCart object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ConversionEventCartBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'currency':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.currency = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
          result.id = valueDes;
          break;
        case r'products':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(ConversionEventProduct)]),
          ) as BuiltList<ConversionEventProduct>?;
          if (valueDes == null) continue;
          result.products.replace(valueDes);
          break;
        case r'total_value':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.totalValue = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ConversionEventCart deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ConversionEventCartBuilder();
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

