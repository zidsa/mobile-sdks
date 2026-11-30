//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'purchase_event_outcome_request.g.dart';

/// PurchaseEventOutcomeRequest
///
/// Properties:
/// * [orderCode] 
/// * [outcome] 
/// * [relayReady] 
@BuiltValue()
abstract class PurchaseEventOutcomeRequest implements Built<PurchaseEventOutcomeRequest, PurchaseEventOutcomeRequestBuilder> {
  @BuiltValueField(wireName: r'order_code')
  String get orderCode;

  @BuiltValueField(wireName: r'outcome')
  PurchaseEventOutcomeRequestOutcomeEnum get outcome;
  // enum outcomeEnum {  invoked,  failed,  skipped,  invalid,  not_ready,  };

  @BuiltValueField(wireName: r'relay_ready')
  bool? get relayReady;

  PurchaseEventOutcomeRequest._();

  factory PurchaseEventOutcomeRequest([void updates(PurchaseEventOutcomeRequestBuilder b)]) = _$PurchaseEventOutcomeRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PurchaseEventOutcomeRequestBuilder b) => b
      ..relayReady = false;

  @BuiltValueSerializer(custom: true)
  static Serializer<PurchaseEventOutcomeRequest> get serializer => _$PurchaseEventOutcomeRequestSerializer();
}

class _$PurchaseEventOutcomeRequestSerializer implements PrimitiveSerializer<PurchaseEventOutcomeRequest> {
  @override
  final Iterable<Type> types = const [PurchaseEventOutcomeRequest, _$PurchaseEventOutcomeRequest];

  @override
  final String wireName = r'PurchaseEventOutcomeRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PurchaseEventOutcomeRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'order_code';
    yield serializers.serialize(
      object.orderCode,
      specifiedType: const FullType(String),
    );
    yield r'outcome';
    yield serializers.serialize(
      object.outcome,
      specifiedType: const FullType(PurchaseEventOutcomeRequestOutcomeEnum),
    );
    if (object.relayReady != null) {
      yield r'relay_ready';
      yield serializers.serialize(
        object.relayReady,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    PurchaseEventOutcomeRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PurchaseEventOutcomeRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'order_code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.orderCode = valueDes;
          break;
        case r'outcome':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(PurchaseEventOutcomeRequestOutcomeEnum),
          ) as PurchaseEventOutcomeRequestOutcomeEnum;
          result.outcome = valueDes;
          break;
        case r'relay_ready':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.relayReady = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PurchaseEventOutcomeRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PurchaseEventOutcomeRequestBuilder();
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

class PurchaseEventOutcomeRequestOutcomeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'invoked')
  static const PurchaseEventOutcomeRequestOutcomeEnum invoked = _$purchaseEventOutcomeRequestOutcomeEnum_invoked;
  @BuiltValueEnumConst(wireName: r'failed')
  static const PurchaseEventOutcomeRequestOutcomeEnum failed = _$purchaseEventOutcomeRequestOutcomeEnum_failed;
  @BuiltValueEnumConst(wireName: r'skipped')
  static const PurchaseEventOutcomeRequestOutcomeEnum skipped = _$purchaseEventOutcomeRequestOutcomeEnum_skipped;
  @BuiltValueEnumConst(wireName: r'invalid')
  static const PurchaseEventOutcomeRequestOutcomeEnum invalid = _$purchaseEventOutcomeRequestOutcomeEnum_invalid;
  @BuiltValueEnumConst(wireName: r'not_ready')
  static const PurchaseEventOutcomeRequestOutcomeEnum notReady = _$purchaseEventOutcomeRequestOutcomeEnum_notReady;

  static Serializer<PurchaseEventOutcomeRequestOutcomeEnum> get serializer => _$purchaseEventOutcomeRequestOutcomeEnumSerializer;

  const PurchaseEventOutcomeRequestOutcomeEnum._(String name): super(name);

  static BuiltSet<PurchaseEventOutcomeRequestOutcomeEnum> get values => _$purchaseEventOutcomeRequestOutcomeEnumValues;
  static PurchaseEventOutcomeRequestOutcomeEnum valueOf(String name) => _$purchaseEventOutcomeRequestOutcomeEnumValueOf(name);
}

