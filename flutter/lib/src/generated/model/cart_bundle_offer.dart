//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'cart_bundle_offer.g.dart';

/// A bundle offer the cart applied, listed under ``cart.bundle_offers``.
///
/// Properties:
/// * [bundleMode] 
/// * [description] 
/// * [discountTotal] 
/// * [discountTotalString] 
/// * [id] 
/// * [name] 
/// * [usageCount] 
@BuiltValue()
abstract class CartBundleOffer implements Built<CartBundleOffer, CartBundleOfferBuilder> {
  @BuiltValueField(wireName: r'bundle_mode')
  String? get bundleMode;

  @BuiltValueField(wireName: r'description')
  String? get description;

  @BuiltValueField(wireName: r'discount_total')
  num? get discountTotal;

  @BuiltValueField(wireName: r'discount_total_string')
  String? get discountTotalString;

  @BuiltValueField(wireName: r'id')
  JsonObject? get id;

  @BuiltValueField(wireName: r'name')
  String? get name;

  @BuiltValueField(wireName: r'usage_count')
  int? get usageCount;

  CartBundleOffer._();

  factory CartBundleOffer([void updates(CartBundleOfferBuilder b)]) = _$CartBundleOffer;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CartBundleOfferBuilder b) => b
      ..usageCount = 0;

  @BuiltValueSerializer(custom: true)
  static Serializer<CartBundleOffer> get serializer => _$CartBundleOfferSerializer();
}

class _$CartBundleOfferSerializer implements PrimitiveSerializer<CartBundleOffer> {
  @override
  final Iterable<Type> types = const [CartBundleOffer, _$CartBundleOffer];

  @override
  final String wireName = r'CartBundleOffer';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CartBundleOffer object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.bundleMode != null) {
      yield r'bundle_mode';
      yield serializers.serialize(
        object.bundleMode,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.description != null) {
      yield r'description';
      yield serializers.serialize(
        object.description,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.discountTotal != null) {
      yield r'discount_total';
      yield serializers.serialize(
        object.discountTotal,
        specifiedType: const FullType.nullable(num),
      );
    }
    if (object.discountTotalString != null) {
      yield r'discount_total_string';
      yield serializers.serialize(
        object.discountTotalString,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'id';
    yield object.id == null ? null : serializers.serialize(
      object.id,
      specifiedType: const FullType.nullable(JsonObject),
    );
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.usageCount != null) {
      yield r'usage_count';
      yield serializers.serialize(
        object.usageCount,
        specifiedType: const FullType(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    CartBundleOffer object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CartBundleOfferBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'bundle_mode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.bundleMode = valueDes;
          break;
        case r'description':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.description = valueDes;
          break;
        case r'discount_total':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.discountTotal = valueDes;
          break;
        case r'discount_total_string':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.discountTotalString = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
          result.id = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.name = valueDes;
          break;
        case r'usage_count':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.usageCount = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CartBundleOffer deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CartBundleOfferBuilder();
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

