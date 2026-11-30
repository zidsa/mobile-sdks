//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/announcement_bar_style.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'announcement_bar.g.dart';

/// AnnouncementBar
///
/// Properties:
/// * [displayInAllPages] 
/// * [displayInHomepage] 
/// * [link] 
/// * [style] 
/// * [text] 
@BuiltValue()
abstract class AnnouncementBar implements Built<AnnouncementBar, AnnouncementBarBuilder> {
  @BuiltValueField(wireName: r'display_in_all_pages')
  bool? get displayInAllPages;

  @BuiltValueField(wireName: r'display_in_homepage')
  bool? get displayInHomepage;

  @BuiltValueField(wireName: r'link')
  String? get link;

  @BuiltValueField(wireName: r'style')
  AnnouncementBarStyle? get style;

  @BuiltValueField(wireName: r'text')
  String? get text;

  AnnouncementBar._();

  factory AnnouncementBar([void updates(AnnouncementBarBuilder b)]) = _$AnnouncementBar;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AnnouncementBarBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AnnouncementBar> get serializer => _$AnnouncementBarSerializer();
}

class _$AnnouncementBarSerializer implements PrimitiveSerializer<AnnouncementBar> {
  @override
  final Iterable<Type> types = const [AnnouncementBar, _$AnnouncementBar];

  @override
  final String wireName = r'AnnouncementBar';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AnnouncementBar object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.displayInAllPages != null) {
      yield r'display_in_all_pages';
      yield serializers.serialize(
        object.displayInAllPages,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.displayInHomepage != null) {
      yield r'display_in_homepage';
      yield serializers.serialize(
        object.displayInHomepage,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.link != null) {
      yield r'link';
      yield serializers.serialize(
        object.link,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.style != null) {
      yield r'style';
      yield serializers.serialize(
        object.style,
        specifiedType: const FullType(AnnouncementBarStyle),
      );
    }
    if (object.text != null) {
      yield r'text';
      yield serializers.serialize(
        object.text,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    AnnouncementBar object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AnnouncementBarBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'display_in_all_pages':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.displayInAllPages = valueDes;
          break;
        case r'display_in_homepage':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.displayInHomepage = valueDes;
          break;
        case r'link':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.link = valueDes;
          break;
        case r'style':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(AnnouncementBarStyle),
          ) as AnnouncementBarStyle;
          result.style.replace(valueDes);
          break;
        case r'text':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.text = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AnnouncementBar deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AnnouncementBarBuilder();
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

