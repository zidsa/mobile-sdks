//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/return_shipping_fee.dart';
import 'package:built_collection/built_collection.dart';
import 'package:zid_mobile_sdks/src/generated/model/return_reason.dart';
import 'package:zid_mobile_sdks/src/generated/model/return_configuration_product.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'return_configuration.g.dart';

/// What the Return Request page needs, from Backend's configuration.  ``products`` lists every product the customer can pick, returnable or not, so the page can show each one's reason. ``return_policy`` is the policy text at the time of the order, null when no policy was set. ``fee`` is the Return Shipping Fee, VAT included, null when the store charges none; the SDK decides where it shows.
///
/// Properties:
/// * [fee] 
/// * [products] 
/// * [reasons] 
/// * [returnPolicy] 
@BuiltValue()
abstract class ReturnConfiguration implements Built<ReturnConfiguration, ReturnConfigurationBuilder> {
  @BuiltValueField(wireName: r'fee')
  ReturnShippingFee? get fee;

  @BuiltValueField(wireName: r'products')
  BuiltList<ReturnConfigurationProduct> get products;

  @BuiltValueField(wireName: r'reasons')
  BuiltList<ReturnReason> get reasons;

  @BuiltValueField(wireName: r'return_policy')
  String? get returnPolicy;

  ReturnConfiguration._();

  factory ReturnConfiguration([void updates(ReturnConfigurationBuilder b)]) = _$ReturnConfiguration;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ReturnConfigurationBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ReturnConfiguration> get serializer => _$ReturnConfigurationSerializer();
}

class _$ReturnConfigurationSerializer implements PrimitiveSerializer<ReturnConfiguration> {
  @override
  final Iterable<Type> types = const [ReturnConfiguration, _$ReturnConfiguration];

  @override
  final String wireName = r'ReturnConfiguration';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ReturnConfiguration object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.fee != null) {
      yield r'fee';
      yield serializers.serialize(
        object.fee,
        specifiedType: const FullType(ReturnShippingFee),
      );
    }
    yield r'products';
    yield serializers.serialize(
      object.products,
      specifiedType: const FullType(BuiltList, [FullType(ReturnConfigurationProduct)]),
    );
    yield r'reasons';
    yield serializers.serialize(
      object.reasons,
      specifiedType: const FullType(BuiltList, [FullType(ReturnReason)]),
    );
    yield r'return_policy';
    yield object.returnPolicy == null ? null : serializers.serialize(
      object.returnPolicy,
      specifiedType: const FullType.nullable(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ReturnConfiguration object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ReturnConfigurationBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'fee':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ReturnShippingFee),
          ) as ReturnShippingFee;
          result.fee.replace(valueDes);
          break;
        case r'products':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(ReturnConfigurationProduct)]),
          ) as BuiltList<ReturnConfigurationProduct>;
          result.products.replace(valueDes);
          break;
        case r'reasons':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(ReturnReason)]),
          ) as BuiltList<ReturnReason>;
          result.reasons.replace(valueDes);
          break;
        case r'return_policy':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.returnPolicy = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ReturnConfiguration deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ReturnConfigurationBuilder();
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

