//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'checkout_restrictions.g.dart';

/// CheckoutRestrictions
///
/// Properties:
/// * [maximumAllowedSubtotal] 
/// * [minimumRequiredSubtotal] 
@BuiltValue()
abstract class CheckoutRestrictions implements Built<CheckoutRestrictions, CheckoutRestrictionsBuilder> {
  @BuiltValueField(wireName: r'maximum_allowed_subtotal')
  num? get maximumAllowedSubtotal;

  @BuiltValueField(wireName: r'minimum_required_subtotal')
  num? get minimumRequiredSubtotal;

  CheckoutRestrictions._();

  factory CheckoutRestrictions([void updates(CheckoutRestrictionsBuilder b)]) = _$CheckoutRestrictions;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CheckoutRestrictionsBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CheckoutRestrictions> get serializer => _$CheckoutRestrictionsSerializer();
}

class _$CheckoutRestrictionsSerializer implements PrimitiveSerializer<CheckoutRestrictions> {
  @override
  final Iterable<Type> types = const [CheckoutRestrictions, _$CheckoutRestrictions];

  @override
  final String wireName = r'CheckoutRestrictions';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CheckoutRestrictions object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.maximumAllowedSubtotal != null) {
      yield r'maximum_allowed_subtotal';
      yield serializers.serialize(
        object.maximumAllowedSubtotal,
        specifiedType: const FullType.nullable(num),
      );
    }
    if (object.minimumRequiredSubtotal != null) {
      yield r'minimum_required_subtotal';
      yield serializers.serialize(
        object.minimumRequiredSubtotal,
        specifiedType: const FullType.nullable(num),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    CheckoutRestrictions object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CheckoutRestrictionsBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'maximum_allowed_subtotal':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.maximumAllowedSubtotal = valueDes;
          break;
        case r'minimum_required_subtotal':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.minimumRequiredSubtotal = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CheckoutRestrictions deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CheckoutRestrictionsBuilder();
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

