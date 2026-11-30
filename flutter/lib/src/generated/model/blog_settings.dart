//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'blog_settings.g.dart';

/// BlogSettings
///
/// Properties:
/// * [isEnabled] 
@BuiltValue()
abstract class BlogSettings implements Built<BlogSettings, BlogSettingsBuilder> {
  @BuiltValueField(wireName: r'is_enabled')
  bool? get isEnabled;

  BlogSettings._();

  factory BlogSettings([void updates(BlogSettingsBuilder b)]) = _$BlogSettings;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BlogSettingsBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BlogSettings> get serializer => _$BlogSettingsSerializer();
}

class _$BlogSettingsSerializer implements PrimitiveSerializer<BlogSettings> {
  @override
  final Iterable<Type> types = const [BlogSettings, _$BlogSettings];

  @override
  final String wireName = r'BlogSettings';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BlogSettings object, {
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
    BlogSettings object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BlogSettingsBuilder result,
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
  BlogSettings deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BlogSettingsBuilder();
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

