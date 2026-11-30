//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'store_colors.g.dart';

/// StoreColors
///
/// Properties:
/// * [onPrimary] 
/// * [onSecondary] 
/// * [primary] 
/// * [primaryVariant] 
/// * [secondary] 
/// * [secondaryVariant] 
@BuiltValue()
abstract class StoreColors implements Built<StoreColors, StoreColorsBuilder> {
  @BuiltValueField(wireName: r'on_primary')
  String? get onPrimary;

  @BuiltValueField(wireName: r'on_secondary')
  String? get onSecondary;

  @BuiltValueField(wireName: r'primary')
  String? get primary;

  @BuiltValueField(wireName: r'primary_variant')
  String? get primaryVariant;

  @BuiltValueField(wireName: r'secondary')
  String? get secondary;

  @BuiltValueField(wireName: r'secondary_variant')
  String? get secondaryVariant;

  StoreColors._();

  factory StoreColors([void updates(StoreColorsBuilder b)]) = _$StoreColors;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(StoreColorsBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<StoreColors> get serializer => _$StoreColorsSerializer();
}

class _$StoreColorsSerializer implements PrimitiveSerializer<StoreColors> {
  @override
  final Iterable<Type> types = const [StoreColors, _$StoreColors];

  @override
  final String wireName = r'StoreColors';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    StoreColors object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.onPrimary != null) {
      yield r'on_primary';
      yield serializers.serialize(
        object.onPrimary,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.onSecondary != null) {
      yield r'on_secondary';
      yield serializers.serialize(
        object.onSecondary,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.primary != null) {
      yield r'primary';
      yield serializers.serialize(
        object.primary,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.primaryVariant != null) {
      yield r'primary_variant';
      yield serializers.serialize(
        object.primaryVariant,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.secondary != null) {
      yield r'secondary';
      yield serializers.serialize(
        object.secondary,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.secondaryVariant != null) {
      yield r'secondary_variant';
      yield serializers.serialize(
        object.secondaryVariant,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    StoreColors object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required StoreColorsBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'on_primary':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.onPrimary = valueDes;
          break;
        case r'on_secondary':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.onSecondary = valueDes;
          break;
        case r'primary':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.primary = valueDes;
          break;
        case r'primary_variant':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.primaryVariant = valueDes;
          break;
        case r'secondary':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.secondary = valueDes;
          break;
        case r'secondary_variant':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.secondaryVariant = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  StoreColors deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = StoreColorsBuilder();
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

