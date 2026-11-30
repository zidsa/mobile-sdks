//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'update_b2_b_profile_request.g.dart';

/// UpdateB2BProfileRequest
///
/// Properties:
/// * [businessName] 
/// * [commercialRegistration] 
/// * [taxNumber] 
/// * [type] 
@BuiltValue()
abstract class UpdateB2BProfileRequest implements Built<UpdateB2BProfileRequest, UpdateB2BProfileRequestBuilder> {
  @BuiltValueField(wireName: r'business_name')
  String? get businessName;

  @BuiltValueField(wireName: r'commercial_registration')
  String? get commercialRegistration;

  @BuiltValueField(wireName: r'tax_number')
  String? get taxNumber;

  @BuiltValueField(wireName: r'type')
  String get type;

  UpdateB2BProfileRequest._();

  factory UpdateB2BProfileRequest([void updates(UpdateB2BProfileRequestBuilder b)]) = _$UpdateB2BProfileRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(UpdateB2BProfileRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<UpdateB2BProfileRequest> get serializer => _$UpdateB2BProfileRequestSerializer();
}

class _$UpdateB2BProfileRequestSerializer implements PrimitiveSerializer<UpdateB2BProfileRequest> {
  @override
  final Iterable<Type> types = const [UpdateB2BProfileRequest, _$UpdateB2BProfileRequest];

  @override
  final String wireName = r'UpdateB2BProfileRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    UpdateB2BProfileRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.businessName != null) {
      yield r'business_name';
      yield serializers.serialize(
        object.businessName,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.commercialRegistration != null) {
      yield r'commercial_registration';
      yield serializers.serialize(
        object.commercialRegistration,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.taxNumber != null) {
      yield r'tax_number';
      yield serializers.serialize(
        object.taxNumber,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'type';
    yield serializers.serialize(
      object.type,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    UpdateB2BProfileRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required UpdateB2BProfileRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'business_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.businessName = valueDes;
          break;
        case r'commercial_registration':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.commercialRegistration = valueDes;
          break;
        case r'tax_number':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.taxNumber = valueDes;
          break;
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.type = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  UpdateB2BProfileRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = UpdateB2BProfileRequestBuilder();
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

