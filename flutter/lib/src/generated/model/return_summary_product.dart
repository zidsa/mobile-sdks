//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'return_summary_product.g.dart';

/// ReturnSummaryProduct
///
/// Properties:
/// * [orderProductId] 
/// * [quantity] 
@BuiltValue()
abstract class ReturnSummaryProduct implements Built<ReturnSummaryProduct, ReturnSummaryProductBuilder> {
  @BuiltValueField(wireName: r'order_product_id')
  int get orderProductId;

  @BuiltValueField(wireName: r'quantity')
  int get quantity;

  ReturnSummaryProduct._();

  factory ReturnSummaryProduct([void updates(ReturnSummaryProductBuilder b)]) = _$ReturnSummaryProduct;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ReturnSummaryProductBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ReturnSummaryProduct> get serializer => _$ReturnSummaryProductSerializer();
}

class _$ReturnSummaryProductSerializer implements PrimitiveSerializer<ReturnSummaryProduct> {
  @override
  final Iterable<Type> types = const [ReturnSummaryProduct, _$ReturnSummaryProduct];

  @override
  final String wireName = r'ReturnSummaryProduct';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ReturnSummaryProduct object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'order_product_id';
    yield serializers.serialize(
      object.orderProductId,
      specifiedType: const FullType(int),
    );
    yield r'quantity';
    yield serializers.serialize(
      object.quantity,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ReturnSummaryProduct object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ReturnSummaryProductBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'order_product_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.orderProductId = valueDes;
          break;
        case r'quantity':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.quantity = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ReturnSummaryProduct deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ReturnSummaryProductBuilder();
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

