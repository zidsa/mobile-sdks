// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'body_whatsapp_login_auth_whatsapp_post.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BodyWhatsappLoginAuthWhatsappPost
    extends BodyWhatsappLoginAuthWhatsappPost {
  @override
  final String countryCode;
  @override
  final String mobileNumber;
  @override
  final bool? resend;

  factory _$BodyWhatsappLoginAuthWhatsappPost([
    void Function(BodyWhatsappLoginAuthWhatsappPostBuilder)? updates,
  ]) => (BodyWhatsappLoginAuthWhatsappPostBuilder()..update(updates))._build();

  _$BodyWhatsappLoginAuthWhatsappPost._({
    required this.countryCode,
    required this.mobileNumber,
    this.resend,
  }) : super._();
  @override
  BodyWhatsappLoginAuthWhatsappPost rebuild(
    void Function(BodyWhatsappLoginAuthWhatsappPostBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  BodyWhatsappLoginAuthWhatsappPostBuilder toBuilder() =>
      BodyWhatsappLoginAuthWhatsappPostBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BodyWhatsappLoginAuthWhatsappPost &&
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
    return (newBuiltValueToStringHelper(r'BodyWhatsappLoginAuthWhatsappPost')
          ..add('countryCode', countryCode)
          ..add('mobileNumber', mobileNumber)
          ..add('resend', resend))
        .toString();
  }
}

class BodyWhatsappLoginAuthWhatsappPostBuilder
    implements
        Builder<
          BodyWhatsappLoginAuthWhatsappPost,
          BodyWhatsappLoginAuthWhatsappPostBuilder
        > {
  _$BodyWhatsappLoginAuthWhatsappPost? _$v;

  String? _countryCode;
  String? get countryCode => _$this._countryCode;
  set countryCode(String? countryCode) => _$this._countryCode = countryCode;

  String? _mobileNumber;
  String? get mobileNumber => _$this._mobileNumber;
  set mobileNumber(String? mobileNumber) => _$this._mobileNumber = mobileNumber;

  bool? _resend;
  bool? get resend => _$this._resend;
  set resend(bool? resend) => _$this._resend = resend;

  BodyWhatsappLoginAuthWhatsappPostBuilder() {
    BodyWhatsappLoginAuthWhatsappPost._defaults(this);
  }

  BodyWhatsappLoginAuthWhatsappPostBuilder get _$this {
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
  void replace(BodyWhatsappLoginAuthWhatsappPost other) {
    _$v = other as _$BodyWhatsappLoginAuthWhatsappPost;
  }

  @override
  void update(
    void Function(BodyWhatsappLoginAuthWhatsappPostBuilder)? updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  BodyWhatsappLoginAuthWhatsappPost build() => _build();

  _$BodyWhatsappLoginAuthWhatsappPost _build() {
    final _$result =
        _$v ??
        _$BodyWhatsappLoginAuthWhatsappPost._(
          countryCode: BuiltValueNullFieldError.checkNotNull(
            countryCode,
            r'BodyWhatsappLoginAuthWhatsappPost',
            'countryCode',
          ),
          mobileNumber: BuiltValueNullFieldError.checkNotNull(
            mobileNumber,
            r'BodyWhatsappLoginAuthWhatsappPost',
            'mobileNumber',
          ),
          resend: resend,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
