//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'return_request_payment_status.g.dart';

/// ReturnRequestPaymentStatus
///
/// Properties:
/// * [code] 
/// * [name] 
@BuiltValue()
abstract class ReturnRequestPaymentStatus implements Built<ReturnRequestPaymentStatus, ReturnRequestPaymentStatusBuilder> {
  @BuiltValueField(wireName: r'code')
  ReturnRequestPaymentStatusCodeEnum get code;
  // enum codeEnum {  pending,  paid,  failed,  cancelled,  };

  @BuiltValueField(wireName: r'name')
  String get name;

  ReturnRequestPaymentStatus._();

  factory ReturnRequestPaymentStatus([void updates(ReturnRequestPaymentStatusBuilder b)]) = _$ReturnRequestPaymentStatus;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ReturnRequestPaymentStatusBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ReturnRequestPaymentStatus> get serializer => _$ReturnRequestPaymentStatusSerializer();
}

class _$ReturnRequestPaymentStatusSerializer implements PrimitiveSerializer<ReturnRequestPaymentStatus> {
  @override
  final Iterable<Type> types = const [ReturnRequestPaymentStatus, _$ReturnRequestPaymentStatus];

  @override
  final String wireName = r'ReturnRequestPaymentStatus';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ReturnRequestPaymentStatus object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'code';
    yield serializers.serialize(
      object.code,
      specifiedType: const FullType(ReturnRequestPaymentStatusCodeEnum),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ReturnRequestPaymentStatus object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ReturnRequestPaymentStatusBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ReturnRequestPaymentStatusCodeEnum),
          ) as ReturnRequestPaymentStatusCodeEnum;
          result.code = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ReturnRequestPaymentStatus deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ReturnRequestPaymentStatusBuilder();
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

class ReturnRequestPaymentStatusCodeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'pending')
  static const ReturnRequestPaymentStatusCodeEnum pending = _$returnRequestPaymentStatusCodeEnum_pending;
  @BuiltValueEnumConst(wireName: r'paid')
  static const ReturnRequestPaymentStatusCodeEnum paid = _$returnRequestPaymentStatusCodeEnum_paid;
  @BuiltValueEnumConst(wireName: r'failed')
  static const ReturnRequestPaymentStatusCodeEnum failed = _$returnRequestPaymentStatusCodeEnum_failed;
  @BuiltValueEnumConst(wireName: r'cancelled')
  static const ReturnRequestPaymentStatusCodeEnum cancelled = _$returnRequestPaymentStatusCodeEnum_cancelled;

  static Serializer<ReturnRequestPaymentStatusCodeEnum> get serializer => _$returnRequestPaymentStatusCodeEnumSerializer;

  const ReturnRequestPaymentStatusCodeEnum._(String name): super(name);

  static BuiltSet<ReturnRequestPaymentStatusCodeEnum> get values => _$returnRequestPaymentStatusCodeEnumValues;
  static ReturnRequestPaymentStatusCodeEnum valueOf(String name) => _$returnRequestPaymentStatusCodeEnumValueOf(name);
}

