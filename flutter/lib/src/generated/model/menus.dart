//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'menus.g.dart';

/// Menus
///
/// Properties:
/// * [mainMenu] 
@BuiltValue()
abstract class Menus implements Built<Menus, MenusBuilder> {
  @BuiltValueField(wireName: r'main_menu')
  JsonObject? get mainMenu;

  Menus._();

  factory Menus([void updates(MenusBuilder b)]) = _$Menus;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(MenusBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<Menus> get serializer => _$MenusSerializer();
}

class _$MenusSerializer implements PrimitiveSerializer<Menus> {
  @override
  final Iterable<Type> types = const [Menus, _$Menus];

  @override
  final String wireName = r'Menus';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    Menus object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'main_menu';
    yield object.mainMenu == null ? null : serializers.serialize(
      object.mainMenu,
      specifiedType: const FullType.nullable(JsonObject),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    Menus object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required MenusBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'main_menu':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
          result.mainMenu = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  Menus deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = MenusBuilder();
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

