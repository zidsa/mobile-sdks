//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'body_update_cart_item_cart_items_item_id_patch.g.dart';

/// BodyUpdateCartItemCartItemsItemIdPatch
///
/// Properties:
/// * [quantity] 
@BuiltValue()
abstract class BodyUpdateCartItemCartItemsItemIdPatch implements Built<BodyUpdateCartItemCartItemsItemIdPatch, BodyUpdateCartItemCartItemsItemIdPatchBuilder> {
  @BuiltValueField(wireName: r'quantity')
  int get quantity;

  BodyUpdateCartItemCartItemsItemIdPatch._();

  factory BodyUpdateCartItemCartItemsItemIdPatch([void updates(BodyUpdateCartItemCartItemsItemIdPatchBuilder b)]) = _$BodyUpdateCartItemCartItemsItemIdPatch;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BodyUpdateCartItemCartItemsItemIdPatchBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BodyUpdateCartItemCartItemsItemIdPatch> get serializer => _$BodyUpdateCartItemCartItemsItemIdPatchSerializer();
}

class _$BodyUpdateCartItemCartItemsItemIdPatchSerializer implements PrimitiveSerializer<BodyUpdateCartItemCartItemsItemIdPatch> {
  @override
  final Iterable<Type> types = const [BodyUpdateCartItemCartItemsItemIdPatch, _$BodyUpdateCartItemCartItemsItemIdPatch];

  @override
  final String wireName = r'BodyUpdateCartItemCartItemsItemIdPatch';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BodyUpdateCartItemCartItemsItemIdPatch object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'quantity';
    yield serializers.serialize(
      object.quantity,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BodyUpdateCartItemCartItemsItemIdPatch object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BodyUpdateCartItemCartItemsItemIdPatchBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'quantity':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.quantity = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BodyUpdateCartItemCartItemsItemIdPatch deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BodyUpdateCartItemCartItemsItemIdPatchBuilder();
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

