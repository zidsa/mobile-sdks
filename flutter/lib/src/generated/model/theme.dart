//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'theme.g.dart';

/// Theme
///
/// Properties:
/// * [customCss] 
/// * [customJs] 
/// * [id] 
/// * [isDevStore] 
/// * [namespace] 
/// * [themeId] 
/// * [themeVersionId] 
/// * [type] 
/// * [version] 
@BuiltValue()
abstract class Theme implements Built<Theme, ThemeBuilder> {
  @BuiltValueField(wireName: r'custom_css')
  String? get customCss;

  @BuiltValueField(wireName: r'custom_js')
  String? get customJs;

  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'is_dev_store')
  bool? get isDevStore;

  @BuiltValueField(wireName: r'namespace')
  String get namespace;

  @BuiltValueField(wireName: r'theme_id')
  String? get themeId;

  @BuiltValueField(wireName: r'theme_version_id')
  String get themeVersionId;

  @BuiltValueField(wireName: r'type')
  String? get type;

  @BuiltValueField(wireName: r'version')
  String get version;

  Theme._();

  factory Theme([void updates(ThemeBuilder b)]) = _$Theme;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ThemeBuilder b) => b
      ..isDevStore = false
      ..type = 'theme';

  @BuiltValueSerializer(custom: true)
  static Serializer<Theme> get serializer => _$ThemeSerializer();
}

class _$ThemeSerializer implements PrimitiveSerializer<Theme> {
  @override
  final Iterable<Type> types = const [Theme, _$Theme];

  @override
  final String wireName = r'Theme';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    Theme object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.customCss != null) {
      yield r'custom_css';
      yield serializers.serialize(
        object.customCss,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.customJs != null) {
      yield r'custom_js';
      yield serializers.serialize(
        object.customJs,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    if (object.isDevStore != null) {
      yield r'is_dev_store';
      yield serializers.serialize(
        object.isDevStore,
        specifiedType: const FullType(bool),
      );
    }
    yield r'namespace';
    yield serializers.serialize(
      object.namespace,
      specifiedType: const FullType(String),
    );
    if (object.themeId != null) {
      yield r'theme_id';
      yield serializers.serialize(
        object.themeId,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'theme_version_id';
    yield serializers.serialize(
      object.themeVersionId,
      specifiedType: const FullType(String),
    );
    if (object.type != null) {
      yield r'type';
      yield serializers.serialize(
        object.type,
        specifiedType: const FullType(String),
      );
    }
    yield r'version';
    yield serializers.serialize(
      object.version,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    Theme object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ThemeBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'custom_css':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.customCss = valueDes;
          break;
        case r'custom_js':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.customJs = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'is_dev_store':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isDevStore = valueDes;
          break;
        case r'namespace':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.namespace = valueDes;
          break;
        case r'theme_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.themeId = valueDes;
          break;
        case r'theme_version_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.themeVersionId = valueDes;
          break;
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.type = valueDes;
          break;
        case r'version':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.version = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  Theme deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ThemeBuilder();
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

