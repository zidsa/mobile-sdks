//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'storefront_menu_item.g.dart';

/// StorefrontMenuItem
///
/// Properties:
/// * [id] 
/// * [isSystemPage] 
/// * [items] 
/// * [label] 
/// * [slug] 
/// * [url] 
@BuiltValue()
abstract class StorefrontMenuItem implements Built<StorefrontMenuItem, StorefrontMenuItemBuilder> {
  @BuiltValueField(wireName: r'id')
  JsonObject? get id;

  @BuiltValueField(wireName: r'is_system_page')
  bool? get isSystemPage;

  @BuiltValueField(wireName: r'items')
  BuiltList<StorefrontMenuItem>? get items;

  @BuiltValueField(wireName: r'label')
  String? get label;

  @BuiltValueField(wireName: r'slug')
  String? get slug;

  @BuiltValueField(wireName: r'url')
  String? get url;

  StorefrontMenuItem._();

  factory StorefrontMenuItem([void updates(StorefrontMenuItemBuilder b)]) = _$StorefrontMenuItem;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(StorefrontMenuItemBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<StorefrontMenuItem> get serializer => _$StorefrontMenuItemSerializer();
}

class _$StorefrontMenuItemSerializer implements PrimitiveSerializer<StorefrontMenuItem> {
  @override
  final Iterable<Type> types = const [StorefrontMenuItem, _$StorefrontMenuItem];

  @override
  final String wireName = r'StorefrontMenuItem';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    StorefrontMenuItem object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType.nullable(JsonObject),
      );
    }
    if (object.isSystemPage != null) {
      yield r'is_system_page';
      yield serializers.serialize(
        object.isSystemPage,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.items != null) {
      yield r'items';
      yield serializers.serialize(
        object.items,
        specifiedType: const FullType(BuiltList, [FullType(StorefrontMenuItem)]),
      );
    }
    if (object.label != null) {
      yield r'label';
      yield serializers.serialize(
        object.label,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.slug != null) {
      yield r'slug';
      yield serializers.serialize(
        object.slug,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.url != null) {
      yield r'url';
      yield serializers.serialize(
        object.url,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    StorefrontMenuItem object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required StorefrontMenuItemBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
          result.id = valueDes;
          break;
        case r'is_system_page':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isSystemPage = valueDes;
          break;
        case r'items':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(StorefrontMenuItem)]),
          ) as BuiltList<StorefrontMenuItem>;
          result.items.replace(valueDes);
          break;
        case r'label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.label = valueDes;
          break;
        case r'slug':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.slug = valueDes;
          break;
        case r'url':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.url = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  StorefrontMenuItem deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = StorefrontMenuItemBuilder();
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

