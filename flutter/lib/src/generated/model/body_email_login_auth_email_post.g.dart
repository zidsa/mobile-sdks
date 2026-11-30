// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'body_email_login_auth_email_post.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BodyEmailLoginAuthEmailPost extends BodyEmailLoginAuthEmailPost {
  @override
  final String email;
  @override
  final bool? resend;

  factory _$BodyEmailLoginAuthEmailPost([
    void Function(BodyEmailLoginAuthEmailPostBuilder)? updates,
  ]) => (BodyEmailLoginAuthEmailPostBuilder()..update(updates))._build();

  _$BodyEmailLoginAuthEmailPost._({required this.email, this.resend})
    : super._();
  @override
  BodyEmailLoginAuthEmailPost rebuild(
    void Function(BodyEmailLoginAuthEmailPostBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  BodyEmailLoginAuthEmailPostBuilder toBuilder() =>
      BodyEmailLoginAuthEmailPostBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BodyEmailLoginAuthEmailPost &&
        email == other.email &&
        resend == other.resend;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, resend.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BodyEmailLoginAuthEmailPost')
          ..add('email', email)
          ..add('resend', resend))
        .toString();
  }
}

class BodyEmailLoginAuthEmailPostBuilder
    implements
        Builder<
          BodyEmailLoginAuthEmailPost,
          BodyEmailLoginAuthEmailPostBuilder
        > {
  _$BodyEmailLoginAuthEmailPost? _$v;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  bool? _resend;
  bool? get resend => _$this._resend;
  set resend(bool? resend) => _$this._resend = resend;

  BodyEmailLoginAuthEmailPostBuilder() {
    BodyEmailLoginAuthEmailPost._defaults(this);
  }

  BodyEmailLoginAuthEmailPostBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _email = $v.email;
      _resend = $v.resend;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BodyEmailLoginAuthEmailPost other) {
    _$v = other as _$BodyEmailLoginAuthEmailPost;
  }

  @override
  void update(void Function(BodyEmailLoginAuthEmailPostBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BodyEmailLoginAuthEmailPost build() => _build();

  _$BodyEmailLoginAuthEmailPost _build() {
    final _$result =
        _$v ??
        _$BodyEmailLoginAuthEmailPost._(
          email: BuiltValueNullFieldError.checkNotNull(
            email,
            r'BodyEmailLoginAuthEmailPost',
            'email',
          ),
          resend: resend,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
