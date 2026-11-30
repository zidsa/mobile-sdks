// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'body_verify_whatsapp_login_auth_whatsapp_verify_post.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BodyVerifyWhatsappLoginAuthWhatsappVerifyPost
    extends BodyVerifyWhatsappLoginAuthWhatsappVerifyPost {
  @override
  final String code;
  @override
  final String? countryCode;
  @override
  final bool? isNewsletterSubscriber;
  @override
  final String mobileNumber;

  factory _$BodyVerifyWhatsappLoginAuthWhatsappVerifyPost([
    void Function(BodyVerifyWhatsappLoginAuthWhatsappVerifyPostBuilder)?
    updates,
  ]) =>
      (BodyVerifyWhatsappLoginAuthWhatsappVerifyPostBuilder()..update(updates))
          ._build();

  _$BodyVerifyWhatsappLoginAuthWhatsappVerifyPost._({
    required this.code,
    this.countryCode,
    this.isNewsletterSubscriber,
    required this.mobileNumber,
  }) : super._();
  @override
  BodyVerifyWhatsappLoginAuthWhatsappVerifyPost rebuild(
    void Function(BodyVerifyWhatsappLoginAuthWhatsappVerifyPostBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  BodyVerifyWhatsappLoginAuthWhatsappVerifyPostBuilder toBuilder() =>
      BodyVerifyWhatsappLoginAuthWhatsappVerifyPostBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BodyVerifyWhatsappLoginAuthWhatsappVerifyPost &&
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
    return (newBuiltValueToStringHelper(
            r'BodyVerifyWhatsappLoginAuthWhatsappVerifyPost',
          )
          ..add('code', code)
          ..add('countryCode', countryCode)
          ..add('isNewsletterSubscriber', isNewsletterSubscriber)
          ..add('mobileNumber', mobileNumber))
        .toString();
  }
}

class BodyVerifyWhatsappLoginAuthWhatsappVerifyPostBuilder
    implements
        Builder<
          BodyVerifyWhatsappLoginAuthWhatsappVerifyPost,
          BodyVerifyWhatsappLoginAuthWhatsappVerifyPostBuilder
        > {
  _$BodyVerifyWhatsappLoginAuthWhatsappVerifyPost? _$v;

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

  BodyVerifyWhatsappLoginAuthWhatsappVerifyPostBuilder() {
    BodyVerifyWhatsappLoginAuthWhatsappVerifyPost._defaults(this);
  }

  BodyVerifyWhatsappLoginAuthWhatsappVerifyPostBuilder get _$this {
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
  void replace(BodyVerifyWhatsappLoginAuthWhatsappVerifyPost other) {
    _$v = other as _$BodyVerifyWhatsappLoginAuthWhatsappVerifyPost;
  }

  @override
  void update(
    void Function(BodyVerifyWhatsappLoginAuthWhatsappVerifyPostBuilder)?
    updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  BodyVerifyWhatsappLoginAuthWhatsappVerifyPost build() => _build();

  _$BodyVerifyWhatsappLoginAuthWhatsappVerifyPost _build() {
    final _$result =
        _$v ??
        _$BodyVerifyWhatsappLoginAuthWhatsappVerifyPost._(
          code: BuiltValueNullFieldError.checkNotNull(
            code,
            r'BodyVerifyWhatsappLoginAuthWhatsappVerifyPost',
            'code',
          ),
          countryCode: countryCode,
          isNewsletterSubscriber: isNewsletterSubscriber,
          mobileNumber: BuiltValueNullFieldError.checkNotNull(
            mobileNumber,
            r'BodyVerifyWhatsappLoginAuthWhatsappVerifyPost',
            'mobileNumber',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
