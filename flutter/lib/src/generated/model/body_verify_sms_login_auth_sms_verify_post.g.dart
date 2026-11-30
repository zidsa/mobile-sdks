// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'body_verify_sms_login_auth_sms_verify_post.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BodyVerifySmsLoginAuthSmsVerifyPost
    extends BodyVerifySmsLoginAuthSmsVerifyPost {
  @override
  final String code;
  @override
  final String? countryCode;
  @override
  final bool? isNewsletterSubscriber;
  @override
  final String mobileNumber;

  factory _$BodyVerifySmsLoginAuthSmsVerifyPost([
    void Function(BodyVerifySmsLoginAuthSmsVerifyPostBuilder)? updates,
  ]) =>
      (BodyVerifySmsLoginAuthSmsVerifyPostBuilder()..update(updates))._build();

  _$BodyVerifySmsLoginAuthSmsVerifyPost._({
    required this.code,
    this.countryCode,
    this.isNewsletterSubscriber,
    required this.mobileNumber,
  }) : super._();
  @override
  BodyVerifySmsLoginAuthSmsVerifyPost rebuild(
    void Function(BodyVerifySmsLoginAuthSmsVerifyPostBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  BodyVerifySmsLoginAuthSmsVerifyPostBuilder toBuilder() =>
      BodyVerifySmsLoginAuthSmsVerifyPostBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BodyVerifySmsLoginAuthSmsVerifyPost &&
        code == other.code &&
        countryCode == other.countryCode &&
        isNewsletterSubscriber == other.isNewsletterSubscriber &&
        mobileNumber == other.mobileNumber;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, countryCode.hashCode);
    _$hash = $jc(_$hash, isNewsletterSubscriber.hashCode);
    _$hash = $jc(_$hash, mobileNumber.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BodyVerifySmsLoginAuthSmsVerifyPost')
          ..add('code', code)
          ..add('countryCode', countryCode)
          ..add('isNewsletterSubscriber', isNewsletterSubscriber)
          ..add('mobileNumber', mobileNumber))
        .toString();
  }
}

class BodyVerifySmsLoginAuthSmsVerifyPostBuilder
    implements
        Builder<
          BodyVerifySmsLoginAuthSmsVerifyPost,
          BodyVerifySmsLoginAuthSmsVerifyPostBuilder
        > {
  _$BodyVerifySmsLoginAuthSmsVerifyPost? _$v;

  String? _code;
  String? get code => _$this._code;
  set code(String? code) => _$this._code = code;

  String? _countryCode;
  String? get countryCode => _$this._countryCode;
  set countryCode(String? countryCode) => _$this._countryCode = countryCode;

  bool? _isNewsletterSubscriber;
  bool? get isNewsletterSubscriber => _$this._isNewsletterSubscriber;
  set isNewsletterSubscriber(bool? isNewsletterSubscriber) =>
      _$this._isNewsletterSubscriber = isNewsletterSubscriber;

  String? _mobileNumber;
  String? get mobileNumber => _$this._mobileNumber;
  set mobileNumber(String? mobileNumber) => _$this._mobileNumber = mobileNumber;

  BodyVerifySmsLoginAuthSmsVerifyPostBuilder() {
    BodyVerifySmsLoginAuthSmsVerifyPost._defaults(this);
  }

  BodyVerifySmsLoginAuthSmsVerifyPostBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _code = $v.code;
      _countryCode = $v.countryCode;
      _isNewsletterSubscriber = $v.isNewsletterSubscriber;
      _mobileNumber = $v.mobileNumber;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BodyVerifySmsLoginAuthSmsVerifyPost other) {
    _$v = other as _$BodyVerifySmsLoginAuthSmsVerifyPost;
  }

  @override
  void update(
    void Function(BodyVerifySmsLoginAuthSmsVerifyPostBuilder)? updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  BodyVerifySmsLoginAuthSmsVerifyPost build() => _build();

  _$BodyVerifySmsLoginAuthSmsVerifyPost _build() {
    final _$result =
        _$v ??
        _$BodyVerifySmsLoginAuthSmsVerifyPost._(
          code: BuiltValueNullFieldError.checkNotNull(
            code,
            r'BodyVerifySmsLoginAuthSmsVerifyPost',
            'code',
          ),
          countryCode: countryCode,
          isNewsletterSubscriber: isNewsletterSubscriber,
          mobileNumber: BuiltValueNullFieldError.checkNotNull(
            mobileNumber,
            r'BodyVerifySmsLoginAuthSmsVerifyPost',
            'mobileNumber',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
