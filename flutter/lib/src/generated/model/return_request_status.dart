//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'return_request_status.g.dart';

/// A Return Request status; ``name`` is Backend's translated label.
///
/// Properties:
/// * [code] 
/// * [name] 
@BuiltValue()
abstract class ReturnRequestStatus implements Built<ReturnRequestStatus, ReturnRequestStatusBuilder> {
  @BuiltValueField(wireName: r'code')
  ReturnRequestStatusCodeEnum get code;
  // enum codeEnum {  pending_approval,  awaiting_payment,  approved,  rejected,  cancelled,  in_progress,  completed,  };

  @BuiltValueField(wireName: r'name')
  String get name;

  ReturnRequestStatus._();

  factory ReturnRequestStatus([void updates(ReturnRequestStatusBuilder b)]) = _$ReturnRequestStatus;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ReturnRequestStatusBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ReturnRequestStatus> get serializer => _$ReturnRequestStatusSerializer();
}

class _$ReturnRequestStatusSerializer implements PrimitiveSerializer<ReturnRequestStatus> {
  @override
  final Iterable<Type> types = const [ReturnRequestStatus, _$ReturnRequestStatus];

  @override
  final String wireName = r'ReturnRequestStatus';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ReturnRequestStatus object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'code';
    yield serializers.serialize(
      object.code,
      specifiedType: const FullType(ReturnRequestStatusCodeEnum),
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
    ReturnRequestStatus object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ReturnRequestStatusBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ReturnRequestStatusCodeEnum),
          ) as ReturnRequestStatusCodeEnum;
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
  ReturnRequestStatus deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ReturnRequestStatusBuilder();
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

class ReturnRequestStatusCodeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'pending_approval')
  static const ReturnRequestStatusCodeEnum pendingApproval = _$returnRequestStatusCodeEnum_pendingApproval;
  @BuiltValueEnumConst(wireName: r'awaiting_payment')
  static const ReturnRequestStatusCodeEnum awaitingPayment = _$returnRequestStatusCodeEnum_awaitingPayment;
  @BuiltValueEnumConst(wireName: r'approved')
  static const ReturnRequestStatusCodeEnum approved = _$returnRequestStatusCodeEnum_approved;
  @BuiltValueEnumConst(wireName: r'rejected')
  static const ReturnRequestStatusCodeEnum rejected = _$returnRequestStatusCodeEnum_rejected;
  @BuiltValueEnumConst(wireName: r'cancelled')
  static const ReturnRequestStatusCodeEnum cancelled = _$returnRequestStatusCodeEnum_cancelled;
  @BuiltValueEnumConst(wireName: r'in_progress')
  static const ReturnRequestStatusCodeEnum inProgress = _$returnRequestStatusCodeEnum_inProgress;
  @BuiltValueEnumConst(wireName: r'completed')
  static const ReturnRequestStatusCodeEnum completed = _$returnRequestStatusCodeEnum_completed;

  static Serializer<ReturnRequestStatusCodeEnum> get serializer => _$returnRequestStatusCodeEnumSerializer;

  const ReturnRequestStatusCodeEnum._(String name): super(name);

  static BuiltSet<ReturnRequestStatusCodeEnum> get values => _$returnRequestStatusCodeEnumValues;
  static ReturnRequestStatusCodeEnum valueOf(String name) => _$returnRequestStatusCodeEnumValueOf(name);
}

