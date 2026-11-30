//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'body_create_question_products_product_id_questions_post.g.dart';

/// BodyCreateQuestionProductsProductIdQuestionsPost
///
/// Properties:
/// * [email] 
/// * [isAnonymous] 
/// * [name] 
/// * [question] 
@BuiltValue()
abstract class BodyCreateQuestionProductsProductIdQuestionsPost implements Built<BodyCreateQuestionProductsProductIdQuestionsPost, BodyCreateQuestionProductsProductIdQuestionsPostBuilder> {
  @BuiltValueField(wireName: r'email')
  String get email;

  @BuiltValueField(wireName: r'is_anonymous')
  bool? get isAnonymous;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'question')
  String get question;

  BodyCreateQuestionProductsProductIdQuestionsPost._();

  factory BodyCreateQuestionProductsProductIdQuestionsPost([void updates(BodyCreateQuestionProductsProductIdQuestionsPostBuilder b)]) = _$BodyCreateQuestionProductsProductIdQuestionsPost;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BodyCreateQuestionProductsProductIdQuestionsPostBuilder b) => b
      ..isAnonymous = false;

  @BuiltValueSerializer(custom: true)
  static Serializer<BodyCreateQuestionProductsProductIdQuestionsPost> get serializer => _$BodyCreateQuestionProductsProductIdQuestionsPostSerializer();
}

class _$BodyCreateQuestionProductsProductIdQuestionsPostSerializer implements PrimitiveSerializer<BodyCreateQuestionProductsProductIdQuestionsPost> {
  @override
  final Iterable<Type> types = const [BodyCreateQuestionProductsProductIdQuestionsPost, _$BodyCreateQuestionProductsProductIdQuestionsPost];

  @override
  final String wireName = r'BodyCreateQuestionProductsProductIdQuestionsPost';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BodyCreateQuestionProductsProductIdQuestionsPost object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'email';
    yield serializers.serialize(
      object.email,
      specifiedType: const FullType(String),
    );
    if (object.isAnonymous != null) {
      yield r'is_anonymous';
      yield serializers.serialize(
        object.isAnonymous,
        specifiedType: const FullType(bool),
      );
    }
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    yield r'question';
    yield serializers.serialize(
      object.question,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BodyCreateQuestionProductsProductIdQuestionsPost object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BodyCreateQuestionProductsProductIdQuestionsPostBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'email':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.email = valueDes;
          break;
        case r'is_anonymous':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isAnonymous = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'question':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.question = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BodyCreateQuestionProductsProductIdQuestionsPost deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BodyCreateQuestionProductsProductIdQuestionsPostBuilder();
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

