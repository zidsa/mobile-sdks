//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'announcement_bar_style.g.dart';

/// AnnouncementBarStyle
///
/// Properties:
/// * [backgroundColor] 
/// * [foregroundColor] 
@BuiltValue()
abstract class AnnouncementBarStyle implements Built<AnnouncementBarStyle, AnnouncementBarStyleBuilder> {
  @BuiltValueField(wireName: r'background_color')
  String? get backgroundColor;

  @BuiltValueField(wireName: r'foreground_color')
  String? get foregroundColor;

  AnnouncementBarStyle._();

  factory AnnouncementBarStyle([void updates(AnnouncementBarStyleBuilder b)]) = _$AnnouncementBarStyle;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AnnouncementBarStyleBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AnnouncementBarStyle> get serializer => _$AnnouncementBarStyleSerializer();
}

class _$AnnouncementBarStyleSerializer implements PrimitiveSerializer<AnnouncementBarStyle> {
  @override
  final Iterable<Type> types = const [AnnouncementBarStyle, _$AnnouncementBarStyle];

  @override
  final String wireName = r'AnnouncementBarStyle';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AnnouncementBarStyle object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.backgroundColor != null) {
      yield r'background_color';
      yield serializers.serialize(
        object.backgroundColor,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.foregroundColor != null) {
      yield r'foreground_color';
      yield serializers.serialize(
        object.foregroundColor,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    AnnouncementBarStyle object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AnnouncementBarStyleBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'background_color':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.backgroundColor = valueDes;
          break;
        case r'foreground_color':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.foregroundColor = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AnnouncementBarStyle deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AnnouncementBarStyleBuilder();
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

