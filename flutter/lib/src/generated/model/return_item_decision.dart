//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'return_item_decision.g.dart';

/// The merchant's Item Decision; ``pending`` until Send Decisions.
///
/// Properties:
/// * [code] 
/// * [name] 
@BuiltValue()
abstract class ReturnItemDecision implements Built<ReturnItemDecision, ReturnItemDecisionBuilder> {
  @BuiltValueField(wireName: r'code')
  ReturnItemDecisionCodeEnum get code;
  // enum codeEnum {  pending,  accepted,  rejected,  };

  @BuiltValueField(wireName: r'name')
  String get name;

  ReturnItemDecision._();

  factory ReturnItemDecision([void updates(ReturnItemDecisionBuilder b)]) = _$ReturnItemDecision;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ReturnItemDecisionBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ReturnItemDecision> get serializer => _$ReturnItemDecisionSerializer();
}

class _$ReturnItemDecisionSerializer implements PrimitiveSerializer<ReturnItemDecision> {
  @override
  final Iterable<Type> types = const [ReturnItemDecision, _$ReturnItemDecision];

  @override
  final String wireName = r'ReturnItemDecision';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ReturnItemDecision object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'code';
    yield serializers.serialize(
      object.code,
      specifiedType: const FullType(ReturnItemDecisionCodeEnum),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ReturnItemDecision object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ReturnItemDecisionBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ReturnItemDecisionCodeEnum),
          ) as ReturnItemDecisionCodeEnum;
          result.code = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ReturnItemDecision deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ReturnItemDecisionBuilder();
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

class ReturnItemDecisionCodeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'pending')
  static const ReturnItemDecisionCodeEnum pending = _$returnItemDecisionCodeEnum_pending;
  @BuiltValueEnumConst(wireName: r'accepted')
  static const ReturnItemDecisionCodeEnum accepted = _$returnItemDecisionCodeEnum_accepted;
  @BuiltValueEnumConst(wireName: r'rejected')
  static const ReturnItemDecisionCodeEnum rejected = _$returnItemDecisionCodeEnum_rejected;

  static Serializer<ReturnItemDecisionCodeEnum> get serializer => _$returnItemDecisionCodeEnumSerializer;

  const ReturnItemDecisionCodeEnum._(String name): super(name);

  static BuiltSet<ReturnItemDecisionCodeEnum> get values => _$returnItemDecisionCodeEnumValues;
  static ReturnItemDecisionCodeEnum valueOf(String name) => _$returnItemDecisionCodeEnumValueOf(name);
}

