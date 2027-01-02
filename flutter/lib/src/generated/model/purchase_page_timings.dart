//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'purchase_page_timings.g.dart';

/// PurchasePageTimings
///
/// Properties:
/// * [customerFetchedMs] 
/// * [orderFetchedMs] 
/// * [pageStartedMs] 
/// * [pixelStubsReadyMs] 
/// * [pixelsReadyMs] 
/// * [scriptsLoadedMs] 
@BuiltValue()
abstract class PurchasePageTimings implements Built<PurchasePageTimings, PurchasePageTimingsBuilder> {
  @BuiltValueField(wireName: r'customer_fetched_ms')
  int? get customerFetchedMs;

  @BuiltValueField(wireName: r'order_fetched_ms')
  int? get orderFetchedMs;

  @BuiltValueField(wireName: r'page_started_ms')
  int? get pageStartedMs;

  @BuiltValueField(wireName: r'pixel_stubs_ready_ms')
  int? get pixelStubsReadyMs;

  @BuiltValueField(wireName: r'pixels_ready_ms')
  int? get pixelsReadyMs;

  @BuiltValueField(wireName: r'scripts_loaded_ms')
  int? get scriptsLoadedMs;

  PurchasePageTimings._();

  factory PurchasePageTimings([void updates(PurchasePageTimingsBuilder b)]) = _$PurchasePageTimings;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PurchasePageTimingsBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PurchasePageTimings> get serializer => _$PurchasePageTimingsSerializer();
}

class _$PurchasePageTimingsSerializer implements PrimitiveSerializer<PurchasePageTimings> {
  @override
  final Iterable<Type> types = const [PurchasePageTimings, _$PurchasePageTimings];

  @override
  final String wireName = r'PurchasePageTimings';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PurchasePageTimings object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.customerFetchedMs != null) {
      yield r'customer_fetched_ms';
      yield serializers.serialize(
        object.customerFetchedMs,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.orderFetchedMs != null) {
      yield r'order_fetched_ms';
      yield serializers.serialize(
        object.orderFetchedMs,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.pageStartedMs != null) {
      yield r'page_started_ms';
      yield serializers.serialize(
        object.pageStartedMs,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.pixelStubsReadyMs != null) {
      yield r'pixel_stubs_ready_ms';
      yield serializers.serialize(
        object.pixelStubsReadyMs,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.pixelsReadyMs != null) {
      yield r'pixels_ready_ms';
      yield serializers.serialize(
        object.pixelsReadyMs,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.scriptsLoadedMs != null) {
      yield r'scripts_loaded_ms';
      yield serializers.serialize(
        object.scriptsLoadedMs,
        specifiedType: const FullType.nullable(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    PurchasePageTimings object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PurchasePageTimingsBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'customer_fetched_ms':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.customerFetchedMs = valueDes;
          break;
        case r'order_fetched_ms':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.orderFetchedMs = valueDes;
          break;
        case r'page_started_ms':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.pageStartedMs = valueDes;
          break;
        case r'pixel_stubs_ready_ms':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.pixelStubsReadyMs = valueDes;
          break;
        case r'pixels_ready_ms':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.pixelsReadyMs = valueDes;
          break;
        case r'scripts_loaded_ms':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.scriptsLoadedMs = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PurchasePageTimings deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PurchasePageTimingsBuilder();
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

