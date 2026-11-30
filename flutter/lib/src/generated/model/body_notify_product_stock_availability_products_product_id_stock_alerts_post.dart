//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'body_notify_product_stock_availability_products_product_id_stock_alerts_post.g.dart';

/// BodyNotifyProductStockAvailabilityProductsProductIdStockAlertsPost
///
/// Properties:
/// * [customerEmail] 
/// * [customerName] 
/// * [customerPhoneNumber] 
@BuiltValue()
abstract class BodyNotifyProductStockAvailabilityProductsProductIdStockAlertsPost implements Built<BodyNotifyProductStockAvailabilityProductsProductIdStockAlertsPost, BodyNotifyProductStockAvailabilityProductsProductIdStockAlertsPostBuilder> {
  @BuiltValueField(wireName: r'customer_email')
  String get customerEmail;

  @BuiltValueField(wireName: r'customer_name')
  String? get customerName;

  @BuiltValueField(wireName: r'customer_phone_number')
  String? get customerPhoneNumber;

  BodyNotifyProductStockAvailabilityProductsProductIdStockAlertsPost._();

  factory BodyNotifyProductStockAvailabilityProductsProductIdStockAlertsPost([void updates(BodyNotifyProductStockAvailabilityProductsProductIdStockAlertsPostBuilder b)]) = _$BodyNotifyProductStockAvailabilityProductsProductIdStockAlertsPost;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BodyNotifyProductStockAvailabilityProductsProductIdStockAlertsPostBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BodyNotifyProductStockAvailabilityProductsProductIdStockAlertsPost> get serializer => _$BodyNotifyProductStockAvailabilityProductsProductIdStockAlertsPostSerializer();
}

class _$BodyNotifyProductStockAvailabilityProductsProductIdStockAlertsPostSerializer implements PrimitiveSerializer<BodyNotifyProductStockAvailabilityProductsProductIdStockAlertsPost> {
  @override
  final Iterable<Type> types = const [BodyNotifyProductStockAvailabilityProductsProductIdStockAlertsPost, _$BodyNotifyProductStockAvailabilityProductsProductIdStockAlertsPost];

  @override
  final String wireName = r'BodyNotifyProductStockAvailabilityProductsProductIdStockAlertsPost';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BodyNotifyProductStockAvailabilityProductsProductIdStockAlertsPost object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'customer_email';
    yield serializers.serialize(
      object.customerEmail,
      specifiedType: const FullType(String),
    );
    if (object.customerName != null) {
      yield r'customer_name';
      yield serializers.serialize(
        object.customerName,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.customerPhoneNumber != null) {
      yield r'customer_phone_number';
      yield serializers.serialize(
        object.customerPhoneNumber,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    BodyNotifyProductStockAvailabilityProductsProductIdStockAlertsPost object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BodyNotifyProductStockAvailabilityProductsProductIdStockAlertsPostBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'customer_email':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.customerEmail = valueDes;
          break;
        case r'customer_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.customerName = valueDes;
          break;
        case r'customer_phone_number':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.customerPhoneNumber = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BodyNotifyProductStockAvailabilityProductsProductIdStockAlertsPost deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BodyNotifyProductStockAvailabilityProductsProductIdStockAlertsPostBuilder();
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

