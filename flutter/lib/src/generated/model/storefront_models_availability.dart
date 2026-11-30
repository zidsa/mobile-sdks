//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/countdown.dart';
import 'package:built_collection/built_collection.dart';
import 'package:zid_mobile_sdks/src/generated/model/window.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'storefront_models_availability.g.dart';

/// StorefrontModelsAvailability
///
/// Properties:
/// * [closedNow] - Calculated flag showing whether the store should be considered closed at the moment. 
/// * [closingTimeType] 
/// * [closingType] 
/// * [isAvailableHoursVisible] 
/// * [isStoreBrowsable] 
/// * [isStoreClosed] 
/// * [isTimeCounterDisplayed] 
/// * [message] 
/// * [notifyCustomer] 
/// * [periodEndAt] 
/// * [periodStartAt] 
/// * [recurringWindows] - Normalized recurring weekly windows keyed by day name (e.g., `Monday`). Each window uses minute offsets: `start_min` (inclusive), `end_min` (exclusive), in the configured timezone.Note: recurring windows are not supported with closing type `store_closed`.
/// * [timeUntilClosure] 
/// * [timeUntilReopening] 
/// * [timezone] 
/// * [title] 
@BuiltValue()
abstract class StorefrontModelsAvailability implements Built<StorefrontModelsAvailability, StorefrontModelsAvailabilityBuilder> {
  /// Calculated flag showing whether the store should be considered closed at the moment. 
  @BuiltValueField(wireName: r'closed_now')
  bool get closedNow;

  @BuiltValueField(wireName: r'closing_time_type')
  JsonObject? get closingTimeType;

  @BuiltValueField(wireName: r'closing_type')
  JsonObject? get closingType;

  @BuiltValueField(wireName: r'is_available_hours_visible')
  bool? get isAvailableHoursVisible;

  @BuiltValueField(wireName: r'is_store_browsable')
  bool get isStoreBrowsable;

  @BuiltValueField(wireName: r'is_store_closed')
  bool? get isStoreClosed;

  @BuiltValueField(wireName: r'is_time_counter_displayed')
  bool? get isTimeCounterDisplayed;

  @BuiltValueField(wireName: r'message')
  String? get message;

  @BuiltValueField(wireName: r'notify_customer')
  bool? get notifyCustomer;

  @BuiltValueField(wireName: r'period_end_at')
  DateTime? get periodEndAt;

  @BuiltValueField(wireName: r'period_start_at')
  DateTime? get periodStartAt;

  /// Normalized recurring weekly windows keyed by day name (e.g., `Monday`). Each window uses minute offsets: `start_min` (inclusive), `end_min` (exclusive), in the configured timezone.Note: recurring windows are not supported with closing type `store_closed`.
  @BuiltValueField(wireName: r'recurring_windows')
  BuiltMap<String, BuiltList<Window>>? get recurringWindows;

  @BuiltValueField(wireName: r'time_until_closure')
  Countdown? get timeUntilClosure;

  @BuiltValueField(wireName: r'time_until_reopening')
  Countdown? get timeUntilReopening;

  @BuiltValueField(wireName: r'timezone')
  String? get timezone;

  @BuiltValueField(wireName: r'title')
  String? get title;

  StorefrontModelsAvailability._();

  factory StorefrontModelsAvailability([void updates(StorefrontModelsAvailabilityBuilder b)]) = _$StorefrontModelsAvailability;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(StorefrontModelsAvailabilityBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<StorefrontModelsAvailability> get serializer => _$StorefrontModelsAvailabilitySerializer();
}

class _$StorefrontModelsAvailabilitySerializer implements PrimitiveSerializer<StorefrontModelsAvailability> {
  @override
  final Iterable<Type> types = const [StorefrontModelsAvailability, _$StorefrontModelsAvailability];

  @override
  final String wireName = r'StorefrontModelsAvailability';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    StorefrontModelsAvailability object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'closed_now';
    yield serializers.serialize(
      object.closedNow,
      specifiedType: const FullType(bool),
    );
    if (object.closingTimeType != null) {
      yield r'closing_time_type';
      yield serializers.serialize(
        object.closingTimeType,
        specifiedType: const FullType.nullable(JsonObject),
      );
    }
    if (object.closingType != null) {
      yield r'closing_type';
      yield serializers.serialize(
        object.closingType,
        specifiedType: const FullType.nullable(JsonObject),
      );
    }
    if (object.isAvailableHoursVisible != null) {
      yield r'is_available_hours_visible';
      yield serializers.serialize(
        object.isAvailableHoursVisible,
        specifiedType: const FullType.nullable(bool),
      );
    }
    yield r'is_store_browsable';
    yield serializers.serialize(
      object.isStoreBrowsable,
      specifiedType: const FullType(bool),
    );
    if (object.isStoreClosed != null) {
      yield r'is_store_closed';
      yield serializers.serialize(
        object.isStoreClosed,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.isTimeCounterDisplayed != null) {
      yield r'is_time_counter_displayed';
      yield serializers.serialize(
        object.isTimeCounterDisplayed,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.message != null) {
      yield r'message';
      yield serializers.serialize(
        object.message,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.notifyCustomer != null) {
      yield r'notify_customer';
      yield serializers.serialize(
        object.notifyCustomer,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.periodEndAt != null) {
      yield r'period_end_at';
      yield serializers.serialize(
        object.periodEndAt,
        specifiedType: const FullType.nullable(DateTime),
      );
    }
    if (object.periodStartAt != null) {
      yield r'period_start_at';
      yield serializers.serialize(
        object.periodStartAt,
        specifiedType: const FullType.nullable(DateTime),
      );
    }
    if (object.recurringWindows != null) {
      yield r'recurring_windows';
      yield serializers.serialize(
        object.recurringWindows,
        specifiedType: const FullType(BuiltMap, [FullType(String), FullType(BuiltList, [FullType(Window)])]),
      );
    }
    if (object.timeUntilClosure != null) {
      yield r'time_until_closure';
      yield serializers.serialize(
        object.timeUntilClosure,
        specifiedType: const FullType(Countdown),
      );
    }
    if (object.timeUntilReopening != null) {
      yield r'time_until_reopening';
      yield serializers.serialize(
        object.timeUntilReopening,
        specifiedType: const FullType(Countdown),
      );
    }
    if (object.timezone != null) {
      yield r'timezone';
      yield serializers.serialize(
        object.timezone,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.title != null) {
      yield r'title';
      yield serializers.serialize(
        object.title,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    StorefrontModelsAvailability object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required StorefrontModelsAvailabilityBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'closed_now':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.closedNow = valueDes;
          break;
        case r'closing_time_type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
          result.closingTimeType = valueDes;
          break;
        case r'closing_type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
          result.closingType = valueDes;
          break;
        case r'is_available_hours_visible':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isAvailableHoursVisible = valueDes;
          break;
        case r'is_store_browsable':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isStoreBrowsable = valueDes;
          break;
        case r'is_store_closed':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isStoreClosed = valueDes;
          break;
        case r'is_time_counter_displayed':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isTimeCounterDisplayed = valueDes;
          break;
        case r'message':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.message = valueDes;
          break;
        case r'notify_customer':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.notifyCustomer = valueDes;
          break;
        case r'period_end_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.periodEndAt = valueDes;
          break;
        case r'period_start_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.periodStartAt = valueDes;
          break;
        case r'recurring_windows':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltMap, [FullType(String), FullType(BuiltList, [FullType(Window)])]),
          ) as BuiltMap<String, BuiltList<Window>>;
          result.recurringWindows.replace(valueDes);
          break;
        case r'time_until_closure':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Countdown),
          ) as Countdown;
          result.timeUntilClosure.replace(valueDes);
          break;
        case r'time_until_reopening':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Countdown),
          ) as Countdown;
          result.timeUntilReopening.replace(valueDes);
          break;
        case r'timezone':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.timezone = valueDes;
          break;
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.title = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  StorefrontModelsAvailability deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = StorefrontModelsAvailabilityBuilder();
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

