//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'reverse_order_label_request.g.dart';

/// ReverseOrderLabelRequest
///
/// Properties:
/// * [id] 
/// * [isPartial] 
/// * [orderId] 
/// * [reason] 
/// * [reverseTotal] 
/// * [storeId] 
@BuiltValue()
abstract class ReverseOrderLabelRequest implements Built<ReverseOrderLabelRequest, ReverseOrderLabelRequestBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'is_partial')
  bool? get isPartial;

  @BuiltValueField(wireName: r'order_id')
  int get orderId;

  @BuiltValueField(wireName: r'reason')
  BuiltList<JsonObject?>? get reason;

  @BuiltValueField(wireName: r'reverse_total')
  String get reverseTotal;

  @BuiltValueField(wireName: r'store_id')
  String get storeId;

  ReverseOrderLabelRequest._();

  factory ReverseOrderLabelRequest([void updates(ReverseOrderLabelRequestBuilder b)]) = _$ReverseOrderLabelRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ReverseOrderLabelRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ReverseOrderLabelRequest> get serializer => _$ReverseOrderLabelRequestSerializer();
}

class _$ReverseOrderLabelRequestSerializer implements PrimitiveSerializer<ReverseOrderLabelRequest> {
  @override
  final Iterable<Type> types = const [ReverseOrderLabelRequest, _$ReverseOrderLabelRequest];

  @override
  final String wireName = r'ReverseOrderLabelRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ReverseOrderLabelRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    if (object.isPartial != null) {
      yield r'is_partial';
      yield serializers.serialize(
        object.isPartial,
        specifiedType: const FullType.nullable(bool),
      );
    }
    yield r'order_id';
    yield serializers.serialize(
      object.orderId,
      specifiedType: const FullType(int),
    );
    if (object.reason != null) {
      yield r'reason';
      yield serializers.serialize(
        object.reason,
        specifiedType: const FullType(BuiltList, [FullType.nullable(JsonObject)]),
      );
    }
    yield r'reverse_total';
    yield serializers.serialize(
      object.reverseTotal,
      specifiedType: const FullType(String),
    );
    yield r'store_id';
    yield serializers.serialize(
      object.storeId,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ReverseOrderLabelRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ReverseOrderLabelRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'is_partial':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isPartial = valueDes;
          break;
        case r'order_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.orderId = valueDes;
          break;
        case r'reason':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType.nullable(JsonObject)]),
          ) as BuiltList<JsonObject?>;
          result.reason.replace(valueDes);
          break;
        case r'reverse_total':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.reverseTotal = valueDes;
          break;
        case r'store_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.storeId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ReverseOrderLabelRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ReverseOrderLabelRequestBuilder();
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

