// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'body_create_question_products_product_id_questions_post.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BodyCreateQuestionProductsProductIdQuestionsPost
    extends BodyCreateQuestionProductsProductIdQuestionsPost {
  @override
  final String email;
  @override
  final bool? isAnonymous;
  @override
  final String name;
  @override
  final String question;

  factory _$BodyCreateQuestionProductsProductIdQuestionsPost([
    void Function(BodyCreateQuestionProductsProductIdQuestionsPostBuilder)?
    updates,
  ]) =>
      (BodyCreateQuestionProductsProductIdQuestionsPostBuilder()
            ..update(updates))
          ._build();

  _$BodyCreateQuestionProductsProductIdQuestionsPost._({
    required this.email,
    this.isAnonymous,
    required this.name,
    required this.question,
  }) : super._();
  @override
  BodyCreateQuestionProductsProductIdQuestionsPost rebuild(
    void Function(BodyCreateQuestionProductsProductIdQuestionsPostBuilder)
    updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  BodyCreateQuestionProductsProductIdQuestionsPostBuilder toBuilder() =>
      BodyCreateQuestionProductsProductIdQuestionsPostBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BodyCreateQuestionProductsProductIdQuestionsPost &&
        email == other.email &&
        isAnonymous == other.isAnonymous &&
        name == other.name &&
        question == other.question;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, isAnonymous.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, question.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'BodyCreateQuestionProductsProductIdQuestionsPost',
          )
          ..add('email', email)
          ..add('isAnonymous', isAnonymous)
          ..add('name', name)
          ..add('question', question))
        .toString();
  }
}

class BodyCreateQuestionProductsProductIdQuestionsPostBuilder
    implements
        Builder<
          BodyCreateQuestionProductsProductIdQuestionsPost,
          BodyCreateQuestionProductsProductIdQuestionsPostBuilder
        > {
  _$BodyCreateQuestionProductsProductIdQuestionsPost? _$v;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  bool? _isAnonymous;
  bool? get isAnonymous => _$this._isAnonymous;
  set isAnonymous(bool? isAnonymous) => _$this._isAnonymous = isAnonymous;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _question;
  String? get question => _$this._question;
  set question(String? question) => _$this._question = question;

  BodyCreateQuestionProductsProductIdQuestionsPostBuilder() {
    BodyCreateQuestionProductsProductIdQuestionsPost._defaults(this);
  }

  BodyCreateQuestionProductsProductIdQuestionsPostBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _email = $v.email;
      _isAnonymous = $v.isAnonymous;
      _name = $v.name;
      _question = $v.question;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BodyCreateQuestionProductsProductIdQuestionsPost other) {
    _$v = other as _$BodyCreateQuestionProductsProductIdQuestionsPost;
  }

  @override
  void update(
    void Function(BodyCreateQuestionProductsProductIdQuestionsPostBuilder)?
    updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  BodyCreateQuestionProductsProductIdQuestionsPost build() => _build();

  _$BodyCreateQuestionProductsProductIdQuestionsPost _build() {
    final _$result =
        _$v ??
        _$BodyCreateQuestionProductsProductIdQuestionsPost._(
          email: BuiltValueNullFieldError.checkNotNull(
            email,
            r'BodyCreateQuestionProductsProductIdQuestionsPost',
            'email',
          ),
          isAnonymous: isAnonymous,
          name: BuiltValueNullFieldError.checkNotNull(
            name,
            r'BodyCreateQuestionProductsProductIdQuestionsPost',
            'name',
          ),
          question: BuiltValueNullFieldError.checkNotNull(
            question,
            r'BodyCreateQuestionProductsProductIdQuestionsPost',
            'question',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
