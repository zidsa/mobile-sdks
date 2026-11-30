//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'moneyhash_burn_refund_request.g.dart';

/// MoneyhashBurnRefundRequest
///
/// Properties:
/// * [removeCartDiscount] 
/// * [usageId] 
@BuiltValue()
abstract class MoneyhashBurnRefundRequest implements Built<MoneyhashBurnRefundRequest, MoneyhashBurnRefundRequestBuilder> {
  @BuiltValueField(wireName: r'remove_cart_discount')
  bool get removeCartDiscount;

  @BuiltValueField(wireName: r'usage_id')
  String get usageId;

  MoneyhashBurnRefundRequest._();

  factory MoneyhashBurnRefundRequest([void updates(MoneyhashBurnRefundRequestBuilder b)]) = _$MoneyhashBurnRefundRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(MoneyhashBurnRefundRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<MoneyhashBurnRefundRequest> get serializer => _$MoneyhashBurnRefundRequestSerializer();
}

class _$MoneyhashBurnRefundRequestSerializer implements PrimitiveSerializer<MoneyhashBurnRefundRequest> {
  @override
  final Iterable<Type> types = const [MoneyhashBurnRefundRequest, _$MoneyhashBurnRefundRequest];

  @override
  final String wireName = r'MoneyhashBurnRefundRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    MoneyhashBurnRefundRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'remove_cart_discount';
    yield serializers.serialize(
      object.removeCartDiscount,
      specifiedType: const FullType(bool),
    );
    yield r'usage_id';
    yield serializers.serialize(
      object.usageId,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    MoneyhashBurnRefundRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required MoneyhashBurnRefundRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'remove_cart_discount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.removeCartDiscount = valueDes;
          break;
        case r'usage_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.usageId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  MoneyhashBurnRefundRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = MoneyhashBurnRefundRequestBuilder();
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

