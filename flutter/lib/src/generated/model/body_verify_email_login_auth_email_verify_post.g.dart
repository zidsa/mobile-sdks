// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'body_verify_email_login_auth_email_verify_post.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BodyVerifyEmailLoginAuthEmailVerifyPost
    extends BodyVerifyEmailLoginAuthEmailVerifyPost {
  @override
  final String code;
  @override
  final String email;
  @override
  final bool? isNewsletterSubscriber;

  factory _$BodyVerifyEmailLoginAuthEmailVerifyPost([
    void Function(BodyVerifyEmailLoginAuthEmailVerifyPostBuilder)? updates,
  ]) => (BodyVerifyEmailLoginAuthEmailVerifyPostBuilder()..update(updates))
      ._build();

  _$BodyVerifyEmailLoginAuthEmailVerifyPost._({
    required this.code,
    required this.email,
    this.isNewsletterSubscriber,
  }) : super._();
  @override
  BodyVerifyEmailLoginAuthEmailVerifyPost rebuild(
    void Function(BodyVerifyEmailLoginAuthEmailVerifyPostBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  BodyVerifyEmailLoginAuthEmailVerifyPostBuilder toBuilder() =>
      BodyVerifyEmailLoginAuthEmailVerifyPostBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BodyVerifyEmailLoginAuthEmailVerifyPost &&
        code == other.code &&
        email == other.email &&
        isNewsletterSubscriber == other.isNewsletterSubscriber;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, isNewsletterSubscriber.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'BodyVerifyEmailLoginAuthEmailVerifyPost',
          )
          ..add('code', code)
          ..add('email', email)
          ..add('isNewsletterSubscriber', isNewsletterSubscriber))
        .toString();
  }
}

class BodyVerifyEmailLoginAuthEmailVerifyPostBuilder
    implements
        Builder<
          BodyVerifyEmailLoginAuthEmailVerifyPost,
          BodyVerifyEmailLoginAuthEmailVerifyPostBuilder
        > {
  _$BodyVerifyEmailLoginAuthEmailVerifyPost? _$v;

  String? _code;
  String? get code => _$this._code;
  set code(String? code) => _$this._code = code;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  bool? _isNewsletterSubscriber;
  bool? get isNewsletterSubscriber => _$this._isNewsletterSubscriber;
  set isNewsletterSubscriber(bool? isNewsletterSubscriber) =>
      _$this._isNewsletterSubscriber = isNewsletterSubscriber;

  BodyVerifyEmailLoginAuthEmailVerifyPostBuilder() {
    BodyVerifyEmailLoginAuthEmailVerifyPost._defaults(this);
  }

  BodyVerifyEmailLoginAuthEmailVerifyPostBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _code = $v.code;
      _email = $v.email;
      _isNewsletterSubscriber = $v.isNewsletterSubscriber;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BodyVerifyEmailLoginAuthEmailVerifyPost other) {
    _$v = other as _$BodyVerifyEmailLoginAuthEmailVerifyPost;
  }

  @override
  void update(
    void Function(BodyVerifyEmailLoginAuthEmailVerifyPostBuilder)? updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  BodyVerifyEmailLoginAuthEmailVerifyPost build() => _build();

  _$BodyVerifyEmailLoginAuthEmailVerifyPost _build() {
    final _$result =
        _$v ??
        _$BodyVerifyEmailLoginAuthEmailVerifyPost._(
          code: BuiltValueNullFieldError.checkNotNull(
            code,
            r'BodyVerifyEmailLoginAuthEmailVerifyPost',
            'code',
          ),
          email: BuiltValueNullFieldError.checkNotNull(
            email,
            r'BodyVerifyEmailLoginAuthEmailVerifyPost',
            'email',
          ),
          isNewsletterSubscriber: isNewsletterSubscriber,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
