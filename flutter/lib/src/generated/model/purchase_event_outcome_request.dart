//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:zid_mobile_sdks/src/generated/model/purchase_page_timings.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'purchase_event_outcome_request.g.dart';

/// PurchaseEventOutcomeRequest
///
/// Properties:
/// * [error] 
/// * [orderCode] 
/// * [outcome] 
/// * [relayReady] 
/// * [step] 
/// * [timings] 
@BuiltValue()
abstract class PurchaseEventOutcomeRequest implements Built<PurchaseEventOutcomeRequest, PurchaseEventOutcomeRequestBuilder> {
  @BuiltValueField(wireName: r'error')
  String? get error;

  @BuiltValueField(wireName: r'order_code')
  String get orderCode;

  @BuiltValueField(wireName: r'outcome')
  PurchaseEventOutcomeRequestOutcomeEnum get outcome;
  // enum outcomeEnum {  invoked,  failed,  skipped,  invalid,  not_ready,  fetch_failed,  left_before_fetch,  };

  @BuiltValueField(wireName: r'relay_ready')
  bool? get relayReady;

  @BuiltValueField(wireName: r'step')
  String? get step;

  @BuiltValueField(wireName: r'timings')
  PurchasePageTimings? get timings;

  PurchaseEventOutcomeRequest._();

  factory PurchaseEventOutcomeRequest([void updates(PurchaseEventOutcomeRequestBuilder b)]) = _$PurchaseEventOutcomeRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PurchaseEventOutcomeRequestBuilder b) => b
      ..relayReady = false
      ..timings = {};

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
    if (object.error != null) {
      yield r'error';
      yield serializers.serialize(
        object.error,
        specifiedType: const FullType.nullable(String),
      );
    }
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
    if (object.step != null) {
      yield r'step';
      yield serializers.serialize(
        object.step,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.timings != null) {
      yield r'timings';
      yield serializers.serialize(
        object.timings,
        specifiedType: const FullType(PurchasePageTimings),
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
        case r'error':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.error = valueDes;
          break;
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
        case r'step':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.step = valueDes;
          break;
        case r'timings':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(PurchasePageTimings),
          ) as PurchasePageTimings;
          result.timings.replace(valueDes);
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
  @BuiltValueEnumConst(wireName: r'fetch_failed')
  static const PurchaseEventOutcomeRequestOutcomeEnum fetchFailed = _$purchaseEventOutcomeRequestOutcomeEnum_fetchFailed;
  @BuiltValueEnumConst(wireName: r'left_before_fetch')
  static const PurchaseEventOutcomeRequestOutcomeEnum leftBeforeFetch = _$purchaseEventOutcomeRequestOutcomeEnum_leftBeforeFetch;

  static Serializer<PurchaseEventOutcomeRequestOutcomeEnum> get serializer => _$purchaseEventOutcomeRequestOutcomeEnumSerializer;

  const PurchaseEventOutcomeRequestOutcomeEnum._(String name): super(name);

  static BuiltSet<PurchaseEventOutcomeRequestOutcomeEnum> get values => _$purchaseEventOutcomeRequestOutcomeEnumValues;
  static PurchaseEventOutcomeRequestOutcomeEnum valueOf(String name) => _$purchaseEventOutcomeRequestOutcomeEnumValueOf(name);
}

