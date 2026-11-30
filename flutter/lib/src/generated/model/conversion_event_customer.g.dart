// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'conversion_event_customer.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ConversionEventCustomer extends ConversionEventCustomer {
  @override
  final String? email;
  @override
  final String? emailHashed;
  @override
  final JsonObject? externalId;
  @override
  final String? firstname;
  @override
  final bool? isGuest;
  @override
  final String? lastname;
  @override
  final String? mobile;
  @override
  final String? mobileHashed;

  factory _$ConversionEventCustomer([
    void Function(ConversionEventCustomerBuilder)? updates,
  ]) => (ConversionEventCustomerBuilder()..update(updates))._build();

  _$ConversionEventCustomer._({
    this.email,
    this.emailHashed,
    this.externalId,
    this.firstname,
    this.isGuest,
    this.lastname,
    this.mobile,
    this.mobileHashed,
  }) : super._();
  @override
  ConversionEventCustomer rebuild(
    void Function(ConversionEventCustomerBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ConversionEventCustomerBuilder toBuilder() =>
      ConversionEventCustomerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ConversionEventCustomer &&
        email == other.email &&
        emailHashed == other.emailHashed &&
        externalId == other.externalId &&
        firstname == other.firstname &&
        isGuest == other.isGuest &&
        lastname == other.lastname &&
        mobile == other.mobile &&
        mobileHashed == other.mobileHashed;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, emailHashed.hashCode);
    _$hash = $jc(_$hash, externalId.hashCode);
    _$hash = $jc(_$hash, firstname.hashCode);
    _$hash = $jc(_$hash, isGuest.hashCode);
    _$hash = $jc(_$hash, lastname.hashCode);
    _$hash = $jc(_$hash, mobile.hashCode);
    _$hash = $jc(_$hash, mobileHashed.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ConversionEventCustomer')
          ..add('email', email)
          ..add('emailHashed', emailHashed)
          ..add('externalId', externalId)
          ..add('firstname', firstname)
          ..add('isGuest', isGuest)
          ..add('lastname', lastname)
          ..add('mobile', mobile)
          ..add('mobileHashed', mobileHashed))
        .toString();
  }
}

class ConversionEventCustomerBuilder
    implements
        Builder<ConversionEventCustomer, ConversionEventCustomerBuilder> {
  _$ConversionEventCustomer? _$v;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  String? _emailHashed;
  String? get emailHashed => _$this._emailHashed;
  set emailHashed(String? emailHashed) => _$this._emailHashed = emailHashed;

  JsonObject? _externalId;
  JsonObject? get externalId => _$this._externalId;
  set externalId(JsonObject? externalId) => _$this._externalId = externalId;

  String? _firstname;
  String? get firstname => _$this._firstname;
  set firstname(String? firstname) => _$this._firstname = firstname;

  bool? _isGuest;
  bool? get isGuest => _$this._isGuest;
  set isGuest(bool? isGuest) => _$this._isGuest = isGuest;

  String? _lastname;
  String? get lastname => _$this._lastname;
  set lastname(String? lastname) => _$this._lastname = lastname;

  String? _mobile;
  String? get mobile => _$this._mobile;
  set mobile(String? mobile) => _$this._mobile = mobile;

  String? _mobileHashed;
  String? get mobileHashed => _$this._mobileHashed;
  set mobileHashed(String? mobileHashed) => _$this._mobileHashed = mobileHashed;

  ConversionEventCustomerBuilder() {
    ConversionEventCustomer._defaults(this);
  }

  ConversionEventCustomerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _email = $v.email;
      _emailHashed = $v.emailHashed;
      _externalId = $v.externalId;
      _firstname = $v.firstname;
      _isGuest = $v.isGuest;
      _lastname = $v.lastname;
      _mobile = $v.mobile;
      _mobileHashed = $v.mobileHashed;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ConversionEventCustomer other) {
    _$v = other as _$ConversionEventCustomer;
  }

  @override
  void update(void Function(ConversionEventCustomerBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ConversionEventCustomer build() => _build();

  _$ConversionEventCustomer _build() {
    final _$result =
        _$v ??
        _$ConversionEventCustomer._(
          email: email,
          emailHashed: emailHashed,
          externalId: externalId,
          firstname: firstname,
          isGuest: isGuest,
          lastname: lastname,
          mobile: mobile,
          mobileHashed: mobileHashed,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
