//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'policies.g.dart';

/// Policies
///
/// Properties:
/// * [complaintsAndSuggestions] 
/// * [licensing] 
/// * [privacyPolicy] 
/// * [returnExchangePolicy] 
/// * [termsAndConditions] 
@BuiltValue()
abstract class Policies implements Built<Policies, PoliciesBuilder> {
  @BuiltValueField(wireName: r'complaints_and_suggestions')
  BuiltMap<String, JsonObject?>? get complaintsAndSuggestions;

  @BuiltValueField(wireName: r'licensing')
  BuiltMap<String, JsonObject?>? get licensing;

  @BuiltValueField(wireName: r'privacy_policy')
  BuiltMap<String, JsonObject?>? get privacyPolicy;

  @BuiltValueField(wireName: r'return_exchange_policy')
  BuiltMap<String, JsonObject?>? get returnExchangePolicy;

  @BuiltValueField(wireName: r'terms_and_conditions')
  BuiltMap<String, JsonObject?>? get termsAndConditions;

  Policies._();

  factory Policies([void updates(PoliciesBuilder b)]) = _$Policies;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PoliciesBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<Policies> get serializer => _$PoliciesSerializer();
}

class _$PoliciesSerializer implements PrimitiveSerializer<Policies> {
  @override
  final Iterable<Type> types = const [Policies, _$Policies];

  @override
  final String wireName = r'Policies';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    Policies object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.complaintsAndSuggestions != null) {
      yield r'complaints_and_suggestions';
      yield serializers.serialize(
        object.complaintsAndSuggestions,
        specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
      );
    }
    if (object.licensing != null) {
      yield r'licensing';
      yield serializers.serialize(
        object.licensing,
        specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
      );
    }
    if (object.privacyPolicy != null) {
      yield r'privacy_policy';
      yield serializers.serialize(
        object.privacyPolicy,
        specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
      );
    }
    if (object.returnExchangePolicy != null) {
      yield r'return_exchange_policy';
      yield serializers.serialize(
        object.returnExchangePolicy,
        specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
      );
    }
    if (object.termsAndConditions != null) {
      yield r'terms_and_conditions';
      yield serializers.serialize(
        object.termsAndConditions,
        specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    Policies object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PoliciesBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'complaints_and_suggestions':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>?;
          if (valueDes == null) continue;
          result.complaintsAndSuggestions.replace(valueDes);
          break;
        case r'licensing':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>?;
          if (valueDes == null) continue;
          result.licensing.replace(valueDes);
          break;
        case r'privacy_policy':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>?;
          if (valueDes == null) continue;
          result.privacyPolicy.replace(valueDes);
          break;
        case r'return_exchange_policy':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>?;
          if (valueDes == null) continue;
          result.returnExchangePolicy.replace(valueDes);
          break;
        case r'terms_and_conditions':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>?;
          if (valueDes == null) continue;
          result.termsAndConditions.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  Policies deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PoliciesBuilder();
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

