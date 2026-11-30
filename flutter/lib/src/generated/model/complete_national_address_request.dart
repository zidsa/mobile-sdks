//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'complete_national_address_request.g.dart';

/// Mirrors backend `CompleteNationalAddressRequest`.  Only a short code or a map pin is accepted; street, district and city are resolved server side from Saudi Post.
///
/// Properties:
/// * [lat] 
/// * [lng] 
/// * [shortAddress] 
@BuiltValue()
abstract class CompleteNationalAddressRequest implements Built<CompleteNationalAddressRequest, CompleteNationalAddressRequestBuilder> {
  @BuiltValueField(wireName: r'lat')
  num? get lat;

  @BuiltValueField(wireName: r'lng')
  num? get lng;

  @BuiltValueField(wireName: r'short_address')
  String? get shortAddress;

  CompleteNationalAddressRequest._();

  factory CompleteNationalAddressRequest([void updates(CompleteNationalAddressRequestBuilder b)]) = _$CompleteNationalAddressRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CompleteNationalAddressRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CompleteNationalAddressRequest> get serializer => _$CompleteNationalAddressRequestSerializer();
}

class _$CompleteNationalAddressRequestSerializer implements PrimitiveSerializer<CompleteNationalAddressRequest> {
  @override
  final Iterable<Type> types = const [CompleteNationalAddressRequest, _$CompleteNationalAddressRequest];

  @override
  final String wireName = r'CompleteNationalAddressRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CompleteNationalAddressRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.lat != null) {
      yield r'lat';
      yield serializers.serialize(
        object.lat,
        specifiedType: const FullType.nullable(num),
      );
    }
    if (object.lng != null) {
      yield r'lng';
      yield serializers.serialize(
        object.lng,
        specifiedType: const FullType.nullable(num),
      );
    }
    if (object.shortAddress != null) {
      yield r'short_address';
      yield serializers.serialize(
        object.shortAddress,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    CompleteNationalAddressRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CompleteNationalAddressRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'lat':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.lat = valueDes;
          break;
        case r'lng':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.lng = valueDes;
          break;
        case r'short_address':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.shortAddress = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CompleteNationalAddressRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CompleteNationalAddressRequestBuilder();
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

