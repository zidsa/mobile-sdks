//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/price.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'price_range.g.dart';

/// PriceRange
///
/// Properties:
/// * [max] 
/// * [min] 
@BuiltValue()
abstract class PriceRange implements Built<PriceRange, PriceRangeBuilder> {
  @BuiltValueField(wireName: r'max')
  Price get max;

  @BuiltValueField(wireName: r'min')
  Price get min;

  PriceRange._();

  factory PriceRange([void updates(PriceRangeBuilder b)]) = _$PriceRange;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PriceRangeBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PriceRange> get serializer => _$PriceRangeSerializer();
}

class _$PriceRangeSerializer implements PrimitiveSerializer<PriceRange> {
  @override
  final Iterable<Type> types = const [PriceRange, _$PriceRange];

  @override
  final String wireName = r'PriceRange';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PriceRange object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'max';
    yield serializers.serialize(
      object.max,
      specifiedType: const FullType(Price),
    );
    yield r'min';
    yield serializers.serialize(
      object.min,
      specifiedType: const FullType(Price),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    PriceRange object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PriceRangeBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'max':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Price),
          ) as Price;
          result.max.replace(valueDes);
          break;
        case r'min':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Price),
          ) as Price;
          result.min.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PriceRange deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PriceRangeBuilder();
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

