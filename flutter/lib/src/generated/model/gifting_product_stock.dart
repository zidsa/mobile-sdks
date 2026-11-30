//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'gifting_product_stock.g.dart';

/// GiftingProductStock
///
/// Properties:
/// * [available] 
/// * [isInfinite] 
@BuiltValue()
abstract class GiftingProductStock implements Built<GiftingProductStock, GiftingProductStockBuilder> {
  @BuiltValueField(wireName: r'available')
  int? get available;

  @BuiltValueField(wireName: r'is_infinite')
  bool? get isInfinite;

  GiftingProductStock._();

  factory GiftingProductStock([void updates(GiftingProductStockBuilder b)]) = _$GiftingProductStock;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(GiftingProductStockBuilder b) => b
      ..isInfinite = false;

  @BuiltValueSerializer(custom: true)
  static Serializer<GiftingProductStock> get serializer => _$GiftingProductStockSerializer();
}

class _$GiftingProductStockSerializer implements PrimitiveSerializer<GiftingProductStock> {
  @override
  final Iterable<Type> types = const [GiftingProductStock, _$GiftingProductStock];

  @override
  final String wireName = r'GiftingProductStock';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    GiftingProductStock object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.available != null) {
      yield r'available';
      yield serializers.serialize(
        object.available,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.isInfinite != null) {
      yield r'is_infinite';
      yield serializers.serialize(
        object.isInfinite,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    GiftingProductStock object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required GiftingProductStockBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'available':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.available = valueDes;
          break;
        case r'is_infinite':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isInfinite = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  GiftingProductStock deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GiftingProductStockBuilder();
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

