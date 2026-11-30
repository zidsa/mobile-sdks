//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'shipping_badge_setting.g.dart';

/// ShippingBadgeSetting
///
/// Properties:
/// * [badgeType] 
/// * [description] 
/// * [isEnabled] 
/// * [text] 
@BuiltValue()
abstract class ShippingBadgeSetting implements Built<ShippingBadgeSetting, ShippingBadgeSettingBuilder> {
  @BuiltValueField(wireName: r'badge_type')
  ShippingBadgeSettingBadgeTypeEnum get badgeType;
  // enum badgeTypeEnum {  quick_delivery,  pickup,  };

  @BuiltValueField(wireName: r'description')
  String? get description;

  @BuiltValueField(wireName: r'is_enabled')
  bool? get isEnabled;

  @BuiltValueField(wireName: r'text')
  String? get text;

  ShippingBadgeSetting._();

  factory ShippingBadgeSetting([void updates(ShippingBadgeSettingBuilder b)]) = _$ShippingBadgeSetting;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ShippingBadgeSettingBuilder b) => b
      ..isEnabled = false;

  @BuiltValueSerializer(custom: true)
  static Serializer<ShippingBadgeSetting> get serializer => _$ShippingBadgeSettingSerializer();
}

class _$ShippingBadgeSettingSerializer implements PrimitiveSerializer<ShippingBadgeSetting> {
  @override
  final Iterable<Type> types = const [ShippingBadgeSetting, _$ShippingBadgeSetting];

  @override
  final String wireName = r'ShippingBadgeSetting';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ShippingBadgeSetting object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'badge_type';
    yield serializers.serialize(
      object.badgeType,
      specifiedType: const FullType(ShippingBadgeSettingBadgeTypeEnum),
    );
    if (object.description != null) {
      yield r'description';
      yield serializers.serialize(
        object.description,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.isEnabled != null) {
      yield r'is_enabled';
      yield serializers.serialize(
        object.isEnabled,
        specifiedType: const FullType(bool),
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
    ShippingBadgeSetting object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ShippingBadgeSettingBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'badge_type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ShippingBadgeSettingBadgeTypeEnum),
          ) as ShippingBadgeSettingBadgeTypeEnum;
          result.badgeType = valueDes;
          break;
        case r'description':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.description = valueDes;
          break;
        case r'is_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isEnabled = valueDes;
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
  ShippingBadgeSetting deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ShippingBadgeSettingBuilder();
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

class ShippingBadgeSettingBadgeTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'quick_delivery')
  static const ShippingBadgeSettingBadgeTypeEnum quickDelivery = _$shippingBadgeSettingBadgeTypeEnum_quickDelivery;
  @BuiltValueEnumConst(wireName: r'pickup')
  static const ShippingBadgeSettingBadgeTypeEnum pickup = _$shippingBadgeSettingBadgeTypeEnum_pickup;

  static Serializer<ShippingBadgeSettingBadgeTypeEnum> get serializer => _$shippingBadgeSettingBadgeTypeEnumSerializer;

  const ShippingBadgeSettingBadgeTypeEnum._(String name): super(name);

  static BuiltSet<ShippingBadgeSettingBadgeTypeEnum> get values => _$shippingBadgeSettingBadgeTypeEnumValues;
  static ShippingBadgeSettingBadgeTypeEnum valueOf(String name) => _$shippingBadgeSettingBadgeTypeEnumValueOf(name);
}

