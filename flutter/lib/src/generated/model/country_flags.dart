//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'country_flags.g.dart';

/// CountryFlags
///
/// Properties:
/// * [isSmsEnabled] 
@BuiltValue()
abstract class CountryFlags implements Built<CountryFlags, CountryFlagsBuilder> {
  @BuiltValueField(wireName: r'is_sms_enabled')
  bool get isSmsEnabled;

  CountryFlags._();

  factory CountryFlags([void updates(CountryFlagsBuilder b)]) = _$CountryFlags;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CountryFlagsBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CountryFlags> get serializer => _$CountryFlagsSerializer();
}

class _$CountryFlagsSerializer implements PrimitiveSerializer<CountryFlags> {
  @override
  final Iterable<Type> types = const [CountryFlags, _$CountryFlags];

  @override
  final String wireName = r'CountryFlags';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CountryFlags object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'is_sms_enabled';
    yield serializers.serialize(
      object.isSmsEnabled,
      specifiedType: const FullType(bool),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    CountryFlags object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CountryFlagsBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'is_sms_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isSmsEnabled = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CountryFlags deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CountryFlagsBuilder();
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

