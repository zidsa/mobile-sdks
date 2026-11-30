//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'discount_action.g.dart';

/// DiscountAction
///
/// Properties:
/// * [field] 
/// * [multiplier] 
/// * [productIds] 
/// * [productsQuantity] 
/// * [type] 
/// * [value] 
@BuiltValue()
abstract class DiscountAction implements Built<DiscountAction, DiscountActionBuilder> {
  @BuiltValueField(wireName: r'field')
  String get field;

  @BuiltValueField(wireName: r'multiplier')
  int? get multiplier;

  @BuiltValueField(wireName: r'product_ids')
  BuiltList<String>? get productIds;

  @BuiltValueField(wireName: r'products_quantity')
  int? get productsQuantity;

  @BuiltValueField(wireName: r'type')
  String get type;

  @BuiltValueField(wireName: r'value')
  JsonObject? get value;

  DiscountAction._();

  factory DiscountAction([void updates(DiscountActionBuilder b)]) = _$DiscountAction;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DiscountActionBuilder b) => b
      ..multiplier = 0;

  @BuiltValueSerializer(custom: true)
  static Serializer<DiscountAction> get serializer => _$DiscountActionSerializer();
}

class _$DiscountActionSerializer implements PrimitiveSerializer<DiscountAction> {
  @override
  final Iterable<Type> types = const [DiscountAction, _$DiscountAction];

  @override
  final String wireName = r'DiscountAction';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DiscountAction object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'field';
    yield serializers.serialize(
      object.field,
      specifiedType: const FullType(String),
    );
    if (object.multiplier != null) {
      yield r'multiplier';
      yield serializers.serialize(
        object.multiplier,
        specifiedType: const FullType(int),
      );
    }
    if (object.productIds != null) {
      yield r'product_ids';
      yield serializers.serialize(
        object.productIds,
        specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
      );
    }
    if (object.productsQuantity != null) {
      yield r'products_quantity';
      yield serializers.serialize(
        object.productsQuantity,
        specifiedType: const FullType.nullable(int),
      );
    }
    yield r'type';
    yield serializers.serialize(
      object.type,
      specifiedType: const FullType(String),
    );
    if (object.value != null) {
      yield r'value';
      yield serializers.serialize(
        object.value,
        specifiedType: const FullType.nullable(JsonObject),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    DiscountAction object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required DiscountActionBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'field':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.field = valueDes;
          break;
        case r'multiplier':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.multiplier = valueDes;
          break;
        case r'product_ids':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.productIds.replace(valueDes);
          break;
        case r'products_quantity':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.productsQuantity = valueDes;
          break;
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.type = valueDes;
          break;
        case r'value':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
          result.value = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  DiscountAction deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DiscountActionBuilder();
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

