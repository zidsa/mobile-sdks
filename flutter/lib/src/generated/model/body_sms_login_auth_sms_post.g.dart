// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'body_sms_login_auth_sms_post.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BodySmsLoginAuthSmsPost extends BodySmsLoginAuthSmsPost {
  @override
  final String countryCode;
  @override
  final String mobileNumber;
  @override
  final bool? resend;

  factory _$BodySmsLoginAuthSmsPost([
    void Function(BodySmsLoginAuthSmsPostBuilder)? updates,
  ]) => (BodySmsLoginAuthSmsPostBuilder()..update(updates))._build();

  _$BodySmsLoginAuthSmsPost._({
    required this.countryCode,
    required this.mobileNumber,
    this.resend,
  }) : super._();
  @override
  BodySmsLoginAuthSmsPost rebuild(
    void Function(BodySmsLoginAuthSmsPostBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  BodySmsLoginAuthSmsPostBuilder toBuilder() =>
      BodySmsLoginAuthSmsPostBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BodySmsLoginAuthSmsPost &&
        countryCode == other.countryCode &&
        mobileNumber == other.mobileNumber &&
        resend == other.resend;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, countryCode.hashCode);
    _$hash = $jc(_$hash, mobileNumber.hashCode);
    _$hash = $jc(_$hash, resend.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BodySmsLoginAuthSmsPost')
          ..add('countryCode', countryCode)
          ..add('mobileNumber', mobileNumber)
          ..add('resend', resend))
        .toString();
  }
}

class BodySmsLoginAuthSmsPostBuilder
    implements
        Builder<BodySmsLoginAuthSmsPost, BodySmsLoginAuthSmsPostBuilder> {
  _$BodySmsLoginAuthSmsPost? _$v;

  String? _countryCode;
  String? get countryCode => _$this._countryCode;
  set countryCode(String? countryCode) => _$this._countryCode = countryCode;

  String? _mobileNumber;
  String? get mobileNumber => _$this._mobileNumber;
  set mobileNumber(String? mobileNumber) => _$this._mobileNumber = mobileNumber;

  bool? _resend;
  bool? get resend => _$this._resend;
  set resend(bool? resend) => _$this._resend = resend;

  BodySmsLoginAuthSmsPostBuilder() {
    BodySmsLoginAuthSmsPost._defaults(this);
  }

  BodySmsLoginAuthSmsPostBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _countryCode = $v.countryCode;
      _mobileNumber = $v.mobileNumber;
      _resend = $v.resend;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BodySmsLoginAuthSmsPost other) {
    _$v = other as _$BodySmsLoginAuthSmsPost;
  }

  @override
  void update(void Function(BodySmsLoginAuthSmsPostBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BodySmsLoginAuthSmsPost build() => _build();

  _$BodySmsLoginAuthSmsPost _build() {
    final _$result =
        _$v ??
        _$BodySmsLoginAuthSmsPost._(
          countryCode: BuiltValueNullFieldError.checkNotNull(
            countryCode,
            r'BodySmsLoginAuthSmsPost',
            'countryCode',
          ),
          mobileNumber: BuiltValueNullFieldError.checkNotNull(
            mobileNumber,
            r'BodySmsLoginAuthSmsPost',
            'mobileNumber',
          ),
          resend: resend,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
