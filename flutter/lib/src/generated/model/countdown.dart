//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'countdown.g.dart';

/// Countdown
///
/// Properties:
/// * [date] 
/// * [remainingDays] - Whole remaining days until the target datetime.
/// * [remainingHours] - Remaining hours after subtracting full days.
/// * [remainingMinutes] - Remaining minutes after subtracting days and hours.
@BuiltValue()
abstract class Countdown implements Built<Countdown, CountdownBuilder> {
  @BuiltValueField(wireName: r'date')
  DateTime? get date;

  /// Whole remaining days until the target datetime.
  @BuiltValueField(wireName: r'remaining_days')
  int get remainingDays;

  /// Remaining hours after subtracting full days.
  @BuiltValueField(wireName: r'remaining_hours')
  int get remainingHours;

  /// Remaining minutes after subtracting days and hours.
  @BuiltValueField(wireName: r'remaining_minutes')
  int get remainingMinutes;

  Countdown._();

  factory Countdown([void updates(CountdownBuilder b)]) = _$Countdown;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CountdownBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<Countdown> get serializer => _$CountdownSerializer();
}

class _$CountdownSerializer implements PrimitiveSerializer<Countdown> {
  @override
  final Iterable<Type> types = const [Countdown, _$Countdown];

  @override
  final String wireName = r'Countdown';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    Countdown object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.date != null) {
      yield r'date';
      yield serializers.serialize(
        object.date,
        specifiedType: const FullType.nullable(DateTime),
      );
    }
    yield r'remaining_days';
    yield serializers.serialize(
      object.remainingDays,
      specifiedType: const FullType(int),
    );
    yield r'remaining_hours';
    yield serializers.serialize(
      object.remainingHours,
      specifiedType: const FullType(int),
    );
    yield r'remaining_minutes';
    yield serializers.serialize(
      object.remainingMinutes,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    Countdown object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CountdownBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'date':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.date = valueDes;
          break;
        case r'remaining_days':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.remainingDays = valueDes;
          break;
        case r'remaining_hours':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.remainingHours = valueDes;
          break;
        case r'remaining_minutes':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.remainingMinutes = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  Countdown deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CountdownBuilder();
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

