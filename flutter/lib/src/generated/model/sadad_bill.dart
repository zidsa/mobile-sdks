//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/sadad_bill_status.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'sadad_bill.g.dart';

/// The SADAD bill core issues for an order paid via SADAD (ZidPay network 4).  The order exists from bill issuance with a pending payment status; the storefront shows this bill on the order page until it is paid or expires.
///
/// Properties:
/// * [amount] 
/// * [amountString] 
/// * [billNumber] 
/// * [billerCategory] 
/// * [billerName] 
/// * [cancellationRequestedAt] 
/// * [currency] 
/// * [expiresAt] 
/// * [issuedAt] 
/// * [paidAt] 
/// * [status] 
/// * [statusName] 
@BuiltValue()
abstract class SadadBill implements Built<SadadBill, SadadBillBuilder> {
  @BuiltValueField(wireName: r'amount')
  num? get amount;

  @BuiltValueField(wireName: r'amount_string')
  String? get amountString;

  @BuiltValueField(wireName: r'bill_number')
  String get billNumber;

  @BuiltValueField(wireName: r'biller_category')
  String? get billerCategory;

  @BuiltValueField(wireName: r'biller_name')
  String? get billerName;

  @BuiltValueField(wireName: r'cancellation_requested_at')
  DateTime? get cancellationRequestedAt;

  @BuiltValueField(wireName: r'currency')
  String? get currency;

  @BuiltValueField(wireName: r'expires_at')
  DateTime get expiresAt;

  @BuiltValueField(wireName: r'issued_at')
  DateTime? get issuedAt;

  @BuiltValueField(wireName: r'paid_at')
  DateTime? get paidAt;

  @BuiltValueField(wireName: r'status')
  SadadBillStatus get status;
  // enum statusEnum {  pending,  paid,  expired,  cancelled,  };

  @BuiltValueField(wireName: r'status_name')
  String? get statusName;

  SadadBill._();

  factory SadadBill([void updates(SadadBillBuilder b)]) = _$SadadBill;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SadadBillBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SadadBill> get serializer => _$SadadBillSerializer();
}

class _$SadadBillSerializer implements PrimitiveSerializer<SadadBill> {
  @override
  final Iterable<Type> types = const [SadadBill, _$SadadBill];

  @override
  final String wireName = r'SadadBill';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SadadBill object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.amount != null) {
      yield r'amount';
      yield serializers.serialize(
        object.amount,
        specifiedType: const FullType.nullable(num),
      );
    }
    if (object.amountString != null) {
      yield r'amount_string';
      yield serializers.serialize(
        object.amountString,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'bill_number';
    yield serializers.serialize(
      object.billNumber,
      specifiedType: const FullType(String),
    );
    if (object.billerCategory != null) {
      yield r'biller_category';
      yield serializers.serialize(
        object.billerCategory,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.billerName != null) {
      yield r'biller_name';
      yield serializers.serialize(
        object.billerName,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.cancellationRequestedAt != null) {
      yield r'cancellation_requested_at';
      yield serializers.serialize(
        object.cancellationRequestedAt,
        specifiedType: const FullType.nullable(DateTime),
      );
    }
    if (object.currency != null) {
      yield r'currency';
      yield serializers.serialize(
        object.currency,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'expires_at';
    yield serializers.serialize(
      object.expiresAt,
      specifiedType: const FullType(DateTime),
    );
    if (object.issuedAt != null) {
      yield r'issued_at';
      yield serializers.serialize(
        object.issuedAt,
        specifiedType: const FullType.nullable(DateTime),
      );
    }
    if (object.paidAt != null) {
      yield r'paid_at';
      yield serializers.serialize(
        object.paidAt,
        specifiedType: const FullType.nullable(DateTime),
      );
    }
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(SadadBillStatus),
    );
    if (object.statusName != null) {
      yield r'status_name';
      yield serializers.serialize(
        object.statusName,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    SadadBill object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SadadBillBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'amount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.amount = valueDes;
          break;
        case r'amount_string':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.amountString = valueDes;
          break;
        case r'bill_number':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.billNumber = valueDes;
          break;
        case r'biller_category':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.billerCategory = valueDes;
          break;
        case r'biller_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.billerName = valueDes;
          break;
        case r'cancellation_requested_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.cancellationRequestedAt = valueDes;
          break;
        case r'currency':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.currency = valueDes;
          break;
        case r'expires_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.expiresAt = valueDes;
          break;
        case r'issued_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.issuedAt = valueDes;
          break;
        case r'paid_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.paidAt = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SadadBillStatus),
          ) as SadadBillStatus;
          result.status = valueDes;
          break;
        case r'status_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.statusName = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SadadBill deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SadadBillBuilder();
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

