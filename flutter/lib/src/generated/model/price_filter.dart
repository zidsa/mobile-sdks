//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'price_filter.g.dart';

/// PriceFilter
///
/// Properties:
/// * [max] 
/// * [min] 
@BuiltValue()
abstract class PriceFilter implements Built<PriceFilter, PriceFilterBuilder> {
  @BuiltValueField(wireName: r'max')
  int? get max;

  @BuiltValueField(wireName: r'min')
  int? get min;

  PriceFilter._();

  factory PriceFilter([void updates(PriceFilterBuilder b)]) = _$PriceFilter;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PriceFilterBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PriceFilter> get serializer => _$PriceFilterSerializer();
}

class _$PriceFilterSerializer implements PrimitiveSerializer<PriceFilter> {
  @override
  final Iterable<Type> types = const [PriceFilter, _$PriceFilter];

  @override
  final String wireName = r'PriceFilter';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PriceFilter object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.max != null) {
      yield r'max';
      yield serializers.serialize(
        object.max,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.min != null) {
      yield r'min';
      yield serializers.serialize(
        object.min,
        specifiedType: const FullType.nullable(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    PriceFilter object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PriceFilterBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'max':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.max = valueDes;
          break;
        case r'min':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.min = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PriceFilter deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PriceFilterBuilder();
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

