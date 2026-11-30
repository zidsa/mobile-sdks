//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'body_upload_transaction_slip_orders_order_code_transaction_slip_post.g.dart';

/// BodyUploadTransactionSlipOrdersOrderCodeTransactionSlipPost
///
/// Properties:
/// * [senderName] 
/// * [storeBankId] 
/// * [transactionSlip] - Bank transaction slip file
@BuiltValue()
abstract class BodyUploadTransactionSlipOrdersOrderCodeTransactionSlipPost implements Built<BodyUploadTransactionSlipOrdersOrderCodeTransactionSlipPost, BodyUploadTransactionSlipOrdersOrderCodeTransactionSlipPostBuilder> {
  @BuiltValueField(wireName: r'sender_name')
  String get senderName;

  @BuiltValueField(wireName: r'store_bank_id')
  String get storeBankId;

  /// Bank transaction slip file
  @BuiltValueField(wireName: r'transaction_slip')
  String get transactionSlip;

  BodyUploadTransactionSlipOrdersOrderCodeTransactionSlipPost._();

  factory BodyUploadTransactionSlipOrdersOrderCodeTransactionSlipPost([void updates(BodyUploadTransactionSlipOrdersOrderCodeTransactionSlipPostBuilder b)]) = _$BodyUploadTransactionSlipOrdersOrderCodeTransactionSlipPost;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BodyUploadTransactionSlipOrdersOrderCodeTransactionSlipPostBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BodyUploadTransactionSlipOrdersOrderCodeTransactionSlipPost> get serializer => _$BodyUploadTransactionSlipOrdersOrderCodeTransactionSlipPostSerializer();
}

class _$BodyUploadTransactionSlipOrdersOrderCodeTransactionSlipPostSerializer implements PrimitiveSerializer<BodyUploadTransactionSlipOrdersOrderCodeTransactionSlipPost> {
  @override
  final Iterable<Type> types = const [BodyUploadTransactionSlipOrdersOrderCodeTransactionSlipPost, _$BodyUploadTransactionSlipOrdersOrderCodeTransactionSlipPost];

  @override
  final String wireName = r'BodyUploadTransactionSlipOrdersOrderCodeTransactionSlipPost';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BodyUploadTransactionSlipOrdersOrderCodeTransactionSlipPost object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'sender_name';
    yield serializers.serialize(
      object.senderName,
      specifiedType: const FullType(String),
    );
    yield r'store_bank_id';
    yield serializers.serialize(
      object.storeBankId,
      specifiedType: const FullType(String),
    );
    yield r'transaction_slip';
    yield serializers.serialize(
      object.transactionSlip,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BodyUploadTransactionSlipOrdersOrderCodeTransactionSlipPost object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BodyUploadTransactionSlipOrdersOrderCodeTransactionSlipPostBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'sender_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.senderName = valueDes;
          break;
        case r'store_bank_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.storeBankId = valueDes;
          break;
        case r'transaction_slip':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.transactionSlip = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BodyUploadTransactionSlipOrdersOrderCodeTransactionSlipPost deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BodyUploadTransactionSlipOrdersOrderCodeTransactionSlipPostBuilder();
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

