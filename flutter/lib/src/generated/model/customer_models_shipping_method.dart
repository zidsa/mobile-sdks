//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/tracking.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'customer_models_shipping_method.g.dart';

/// CustomerModelsShippingMethod
///
/// Properties:
/// * [code] 
/// * [estimatedDeliveryTime] 
/// * [hadErrorsWhileFetchingWaybill] 
/// * [icon] 
/// * [id] 
/// * [isSystemOption] 
/// * [name] 
/// * [tracking] 
/// * [waybill] 
/// * [waybillTrackingId] 
@BuiltValue()
abstract class CustomerModelsShippingMethod implements Built<CustomerModelsShippingMethod, CustomerModelsShippingMethodBuilder> {
  @BuiltValueField(wireName: r'code')
  String? get code;

  @BuiltValueField(wireName: r'estimated_delivery_time')
  String? get estimatedDeliveryTime;

  @BuiltValueField(wireName: r'had_errors_while_fetching_waybill')
  bool? get hadErrorsWhileFetchingWaybill;

  @BuiltValueField(wireName: r'icon')
  String? get icon;

  @BuiltValueField(wireName: r'id')
  int? get id;

  @BuiltValueField(wireName: r'is_system_option')
  bool get isSystemOption;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'tracking')
  Tracking? get tracking;

  @BuiltValueField(wireName: r'waybill')
  JsonObject? get waybill;

  @BuiltValueField(wireName: r'waybill_tracking_id')
  String? get waybillTrackingId;

  CustomerModelsShippingMethod._();

  factory CustomerModelsShippingMethod([void updates(CustomerModelsShippingMethodBuilder b)]) = _$CustomerModelsShippingMethod;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CustomerModelsShippingMethodBuilder b) => b
      ..hadErrorsWhileFetchingWaybill = false;

  @BuiltValueSerializer(custom: true)
  static Serializer<CustomerModelsShippingMethod> get serializer => _$CustomerModelsShippingMethodSerializer();
}

class _$CustomerModelsShippingMethodSerializer implements PrimitiveSerializer<CustomerModelsShippingMethod> {
  @override
  final Iterable<Type> types = const [CustomerModelsShippingMethod, _$CustomerModelsShippingMethod];

  @override
  final String wireName = r'CustomerModelsShippingMethod';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CustomerModelsShippingMethod object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.code != null) {
      yield r'code';
      yield serializers.serialize(
        object.code,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.estimatedDeliveryTime != null) {
      yield r'estimated_delivery_time';
      yield serializers.serialize(
        object.estimatedDeliveryTime,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.hadErrorsWhileFetchingWaybill != null) {
      yield r'had_errors_while_fetching_waybill';
      yield serializers.serialize(
        object.hadErrorsWhileFetchingWaybill,
        specifiedType: const FullType(bool),
      );
    }
    if (object.icon != null) {
      yield r'icon';
      yield serializers.serialize(
        object.icon,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType.nullable(int),
      );
    }
    yield r'is_system_option';
    yield serializers.serialize(
      object.isSystemOption,
      specifiedType: const FullType(bool),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    if (object.tracking != null) {
      yield r'tracking';
      yield serializers.serialize(
        object.tracking,
        specifiedType: const FullType(Tracking),
      );
    }
    if (object.waybill != null) {
      yield r'waybill';
      yield serializers.serialize(
        object.waybill,
        specifiedType: const FullType.nullable(JsonObject),
      );
    }
    if (object.waybillTrackingId != null) {
      yield r'waybill_tracking_id';
      yield serializers.serialize(
        object.waybillTrackingId,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    CustomerModelsShippingMethod object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CustomerModelsShippingMethodBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.code = valueDes;
          break;
        case r'estimated_delivery_time':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.estimatedDeliveryTime = valueDes;
          break;
        case r'had_errors_while_fetching_waybill':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.hadErrorsWhileFetchingWaybill = valueDes;
          break;
        case r'icon':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.icon = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.id = valueDes;
          break;
        case r'is_system_option':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isSystemOption = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'tracking':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Tracking),
          ) as Tracking;
          result.tracking.replace(valueDes);
          break;
        case r'waybill':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
          result.waybill = valueDes;
          break;
        case r'waybill_tracking_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.waybillTrackingId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CustomerModelsShippingMethod deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CustomerModelsShippingMethodBuilder();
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

