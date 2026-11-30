// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'apple_pay_confirm_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ApplePayConfirmRequest extends ApplePayConfirmRequest {
  @override
  final String? district;
  @override
  final String email;
  @override
  final String name;
  @override
  final String paymentToken;
  @override
  final String phone;
  @override
  final String? postalCode;
  @override
  final String? street;

  factory _$ApplePayConfirmRequest([
    void Function(ApplePayConfirmRequestBuilder)? updates,
  ]) => (ApplePayConfirmRequestBuilder()..update(updates))._build();

  _$ApplePayConfirmRequest._({
    this.district,
    required this.email,
    required this.name,
    required this.paymentToken,
    required this.phone,
    this.postalCode,
    this.street,
  }) : super._();
  @override
  ApplePayConfirmRequest rebuild(
    void Function(ApplePayConfirmRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ApplePayConfirmRequestBuilder toBuilder() =>
      ApplePayConfirmRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ApplePayConfirmRequest &&
        district == other.district &&
        email == other.email &&
        name == other.name &&
        paymentToken == other.paymentToken &&
        phone == other.phone &&
        postalCode == other.postalCode &&
        street == other.street;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, district.hashCode);
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, paymentToken.hashCode);
    _$hash = $jc(_$hash, phone.hashCode);
    _$hash = $jc(_$hash, postalCode.hashCode);
    _$hash = $jc(_$hash, street.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ApplePayConfirmRequest')
          ..add('district', district)
          ..add('email', email)
          ..add('name', name)
          ..add('paymentToken', paymentToken)
          ..add('phone', phone)
          ..add('postalCode', postalCode)
          ..add('street', street))
        .toString();
  }
}

class ApplePayConfirmRequestBuilder
    implements Builder<ApplePayConfirmRequest, ApplePayConfirmRequestBuilder> {
  _$ApplePayConfirmRequest? _$v;

  String? _district;
  String? get district => _$this._district;
  set district(String? district) => _$this._district = district;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _paymentToken;
  String? get paymentToken => _$this._paymentToken;
  set paymentToken(String? paymentToken) => _$this._paymentToken = paymentToken;

  String? _phone;
  String? get phone => _$this._phone;
  set phone(String? phone) => _$this._phone = phone;

  String? _postalCode;
  String? get postalCode => _$this._postalCode;
  set postalCode(String? postalCode) => _$this._postalCode = postalCode;

  String? _street;
  String? get street => _$this._street;
  set street(String? street) => _$this._street = street;

  ApplePayConfirmRequestBuilder() {
    ApplePayConfirmRequest._defaults(this);
  }

  ApplePayConfirmRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _district = $v.district;
      _email = $v.email;
      _name = $v.name;
      _paymentToken = $v.paymentToken;
      _phone = $v.phone;
      _postalCode = $v.postalCode;
      _street = $v.street;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ApplePayConfirmRequest other) {
    _$v = other as _$ApplePayConfirmRequest;
  }

  @override
  void update(void Function(ApplePayConfirmRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ApplePayConfirmRequest build() => _build();

  _$ApplePayConfirmRequest _build() {
    final _$result =
        _$v ??
        _$ApplePayConfirmRequest._(
          district: district,
          email: BuiltValueNullFieldError.checkNotNull(
            email,
            r'ApplePayConfirmRequest',
            'email',
          ),
          name: BuiltValueNullFieldError.checkNotNull(
            name,
            r'ApplePayConfirmRequest',
            'name',
          ),
          paymentToken: BuiltValueNullFieldError.checkNotNull(
            paymentToken,
            r'ApplePayConfirmRequest',
            'paymentToken',
          ),
          phone: BuiltValueNullFieldError.checkNotNull(
            phone,
            r'ApplePayConfirmRequest',
            'phone',
          ),
          postalCode: postalCode,
          street: street,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
