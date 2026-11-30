//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/custom_option_field_type.dart';
import 'package:built_collection/built_collection.dart';
import 'package:zid_mobile_sdks/src/generated/model/custom_option_field_choice.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'custom_option_field.g.dart';

/// CustomOptionField
///
/// Properties:
/// * [canChooseMultipleOptions] 
/// * [choices] 
/// * [displayOrder] 
/// * [hint] 
/// * [id] 
/// * [isRequired] 
/// * [label] 
/// * [maxChoices] 
/// * [minChoices] 
/// * [type] 
@BuiltValue()
abstract class CustomOptionField implements Built<CustomOptionField, CustomOptionFieldBuilder> {
  @BuiltValueField(wireName: r'can_choose_multiple_options')
  bool get canChooseMultipleOptions;

  @BuiltValueField(wireName: r'choices')
  BuiltList<CustomOptionFieldChoice>? get choices;

  @BuiltValueField(wireName: r'display_order')
  int? get displayOrder;

  @BuiltValueField(wireName: r'hint')
  String? get hint;

  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'is_required')
  bool get isRequired;

  @BuiltValueField(wireName: r'label')
  String? get label;

  @BuiltValueField(wireName: r'max_choices')
  int? get maxChoices;

  @BuiltValueField(wireName: r'min_choices')
  int? get minChoices;

  @BuiltValueField(wireName: r'type')
  CustomOptionFieldType get type;
  // enum typeEnum {  CHECKBOX,  DROPDOWN,  };

  CustomOptionField._();

  factory CustomOptionField([void updates(CustomOptionFieldBuilder b)]) = _$CustomOptionField;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CustomOptionFieldBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CustomOptionField> get serializer => _$CustomOptionFieldSerializer();
}

class _$CustomOptionFieldSerializer implements PrimitiveSerializer<CustomOptionField> {
  @override
  final Iterable<Type> types = const [CustomOptionField, _$CustomOptionField];

  @override
  final String wireName = r'CustomOptionField';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CustomOptionField object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'can_choose_multiple_options';
    yield serializers.serialize(
      object.canChooseMultipleOptions,
      specifiedType: const FullType(bool),
    );
    if (object.choices != null) {
      yield r'choices';
      yield serializers.serialize(
        object.choices,
        specifiedType: const FullType(BuiltList, [FullType(CustomOptionFieldChoice)]),
      );
    }
    if (object.displayOrder != null) {
      yield r'display_order';
      yield serializers.serialize(
        object.displayOrder,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.hint != null) {
      yield r'hint';
      yield serializers.serialize(
        object.hint,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'is_required';
    yield serializers.serialize(
      object.isRequired,
      specifiedType: const FullType(bool),
    );
    if (object.label != null) {
      yield r'label';
      yield serializers.serialize(
        object.label,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.maxChoices != null) {
      yield r'max_choices';
      yield serializers.serialize(
        object.maxChoices,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.minChoices != null) {
      yield r'min_choices';
      yield serializers.serialize(
        object.minChoices,
        specifiedType: const FullType.nullable(int),
      );
    }
    yield r'type';
    yield serializers.serialize(
      object.type,
      specifiedType: const FullType(CustomOptionFieldType),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    CustomOptionField object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CustomOptionFieldBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'can_choose_multiple_options':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.canChooseMultipleOptions = valueDes;
          break;
        case r'choices':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(CustomOptionFieldChoice)]),
          ) as BuiltList<CustomOptionFieldChoice>;
          result.choices.replace(valueDes);
          break;
        case r'display_order':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.displayOrder = valueDes;
          break;
        case r'hint':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.hint = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'is_required':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isRequired = valueDes;
          break;
        case r'label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.label = valueDes;
          break;
        case r'max_choices':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.maxChoices = valueDes;
          break;
        case r'min_choices':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.minChoices = valueDes;
          break;
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(CustomOptionFieldType),
          ) as CustomOptionFieldType;
          result.type = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CustomOptionField deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CustomOptionFieldBuilder();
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

