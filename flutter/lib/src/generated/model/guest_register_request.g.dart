// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'guest_register_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$GuestRegisterRequest extends GuestRegisterRequest {
  @override
  final String countryCode;
  @override
  final String? email;
  @override
  final String mobileNumber;
  @override
  final String? name;
  @override
  final bool? overrideRequiredShipping;

  factory _$GuestRegisterRequest([
    void Function(GuestRegisterRequestBuilder)? updates,
  ]) => (GuestRegisterRequestBuilder()..update(updates))._build();

  _$GuestRegisterRequest._({
    required this.countryCode,
    this.email,
    required this.mobileNumber,
    this.name,
    this.overrideRequiredShipping,
  }) : super._();
  @override
  GuestRegisterRequest rebuild(
    void Function(GuestRegisterRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  GuestRegisterRequestBuilder toBuilder() =>
      GuestRegisterRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GuestRegisterRequest &&
        countryCode == other.countryCode &&
        email == other.email &&
        mobileNumber == other.mobileNumber &&
        name == other.name &&
        overrideRequiredShipping == other.overrideRequiredShipping;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, countryCode.hashCode);
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, mobileNumber.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, overrideRequiredShipping.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GuestRegisterRequest')
          ..add('countryCode', countryCode)
          ..add('email', email)
          ..add('mobileNumber', mobileNumber)
          ..add('name', name)
          ..add('overrideRequiredShipping', overrideRequiredShipping))
        .toString();
  }
}

class GuestRegisterRequestBuilder
    implements Builder<GuestRegisterRequest, GuestRegisterRequestBuilder> {
  _$GuestRegisterRequest? _$v;

  String? _countryCode;
  String? get countryCode => _$this._countryCode;
  set countryCode(String? countryCode) => _$this._countryCode = countryCode;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  String? _mobileNumber;
  String? get mobileNumber => _$this._mobileNumber;
  set mobileNumber(String? mobileNumber) => _$this._mobileNumber = mobileNumber;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  bool? _overrideRequiredShipping;
  bool? get overrideRequiredShipping => _$this._overrideRequiredShipping;
  set overrideRequiredShipping(bool? overrideRequiredShipping) =>
      _$this._overrideRequiredShipping = overrideRequiredShipping;

  GuestRegisterRequestBuilder() {
    GuestRegisterRequest._defaults(this);
  }

  GuestRegisterRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _countryCode = $v.countryCode;
      _email = $v.email;
      _mobileNumber = $v.mobileNumber;
      _name = $v.name;
      _overrideRequiredShipping = $v.overrideRequiredShipping;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GuestRegisterRequest other) {
    _$v = other as _$GuestRegisterRequest;
  }

  @override
  void update(void Function(GuestRegisterRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GuestRegisterRequest build() => _build();

  _$GuestRegisterRequest _build() {
    final _$result =
        _$v ??
        _$GuestRegisterRequest._(
          countryCode: BuiltValueNullFieldError.checkNotNull(
            countryCode,
            r'GuestRegisterRequest',
            'countryCode',
          ),
          email: email,
          mobileNumber: BuiltValueNullFieldError.checkNotNull(
            mobileNumber,
            r'GuestRegisterRequest',
            'mobileNumber',
          ),
          name: name,
          overrideRequiredShipping: overrideRequiredShipping,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
