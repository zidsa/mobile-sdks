//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'bundle_sub_item.g.dart';

/// BundleSubItem
///
/// Properties:
/// * [productName] 
/// * [quantity] 
@BuiltValue()
abstract class BundleSubItem implements Built<BundleSubItem, BundleSubItemBuilder> {
  @BuiltValueField(wireName: r'product_name')
  String get productName;

  @BuiltValueField(wireName: r'quantity')
  int get quantity;

  BundleSubItem._();

  factory BundleSubItem([void updates(BundleSubItemBuilder b)]) = _$BundleSubItem;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BundleSubItemBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BundleSubItem> get serializer => _$BundleSubItemSerializer();
}

class _$BundleSubItemSerializer implements PrimitiveSerializer<BundleSubItem> {
  @override
  final Iterable<Type> types = const [BundleSubItem, _$BundleSubItem];

  @override
  final String wireName = r'BundleSubItem';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BundleSubItem object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'product_name';
    yield serializers.serialize(
      object.productName,
      specifiedType: const FullType(String),
    );
    yield r'quantity';
    yield serializers.serialize(
      object.quantity,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BundleSubItem object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BundleSubItemBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'product_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.productName = valueDes;
          break;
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
  BundleSubItem deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BundleSubItemBuilder();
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

