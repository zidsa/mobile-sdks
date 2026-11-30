//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'brands_settings.g.dart';

/// BrandsSettings
///
/// Properties:
/// * [isEnabled] 
@BuiltValue()
abstract class BrandsSettings implements Built<BrandsSettings, BrandsSettingsBuilder> {
  @BuiltValueField(wireName: r'is_enabled')
  bool? get isEnabled;

  BrandsSettings._();

  factory BrandsSettings([void updates(BrandsSettingsBuilder b)]) = _$BrandsSettings;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BrandsSettingsBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BrandsSettings> get serializer => _$BrandsSettingsSerializer();
}

class _$BrandsSettingsSerializer implements PrimitiveSerializer<BrandsSettings> {
  @override
  final Iterable<Type> types = const [BrandsSettings, _$BrandsSettings];

  @override
  final String wireName = r'BrandsSettings';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BrandsSettings object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.isEnabled != null) {
      yield r'is_enabled';
      yield serializers.serialize(
        object.isEnabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    BrandsSettings object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BrandsSettingsBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'is_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isEnabled = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BrandsSettings deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BrandsSettingsBuilder();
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

