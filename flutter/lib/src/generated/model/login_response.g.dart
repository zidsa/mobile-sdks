// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const LoginResponseChannelEnum _$loginResponseChannelEnum_sms =
    const LoginResponseChannelEnum._('sms');
const LoginResponseChannelEnum _$loginResponseChannelEnum_email =
    const LoginResponseChannelEnum._('email');
const LoginResponseChannelEnum _$loginResponseChannelEnum_whatsapp =
    const LoginResponseChannelEnum._('whatsapp');

LoginResponseChannelEnum _$loginResponseChannelEnumValueOf(String name) {
  switch (name) {
    case 'sms':
      return _$loginResponseChannelEnum_sms;
    case 'email':
      return _$loginResponseChannelEnum_email;
    case 'whatsapp':
      return _$loginResponseChannelEnum_whatsapp;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<LoginResponseChannelEnum> _$loginResponseChannelEnumValues =
    BuiltSet<LoginResponseChannelEnum>(const <LoginResponseChannelEnum>[
      _$loginResponseChannelEnum_sms,
      _$loginResponseChannelEnum_email,
      _$loginResponseChannelEnum_whatsapp,
    ]);

Serializer<LoginResponseChannelEnum> _$loginResponseChannelEnumSerializer =
    _$LoginResponseChannelEnumSerializer();

class _$LoginResponseChannelEnumSerializer
    implements PrimitiveSerializer<LoginResponseChannelEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'sms': 'sms',
    'email': 'email',
    'whatsapp': 'whatsapp',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'sms': 'sms',
    'email': 'email',
    'whatsapp': 'whatsapp',
  };

  @override
  final Iterable<Type> types = const <Type>[LoginResponseChannelEnum];
  @override
  final String wireName = 'LoginResponseChannelEnum';

  @override
  Object serialize(
    Serializers serializers,
    LoginResponseChannelEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  LoginResponseChannelEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => LoginResponseChannelEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$LoginResponse extends LoginResponse {
  @override
  final String? cartSessionId;
  @override
  final LoginResponseChannelEnum? channel;
  @override
  final String? countryCode;
  @override
  final int? customerId;
  @override
  final String? email;
  @override
  final bool? emailExists;
  @override
  final bool? hasAddresses;
  @override
  final bool? isActiveAbandonedCartMerged;
  @override
  final JsonObject? loginType;
  @override
  final String? mobile;
  @override
  final String? mobileNumber;
  @override
  final String? sentAt;
  @override
  final JsonObject? status;

  factory _$LoginResponse([void Function(LoginResponseBuilder)? updates]) =>
      (LoginResponseBuilder()..update(updates))._build();

  _$LoginResponse._({
    this.cartSessionId,
    this.channel,
    this.countryCode,
    this.customerId,
    this.email,
    this.emailExists,
    this.hasAddresses,
    this.isActiveAbandonedCartMerged,
    this.loginType,
    this.mobile,
    this.mobileNumber,
    this.sentAt,
    this.status,
  }) : super._();
  @override
  LoginResponse rebuild(void Function(LoginResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  LoginResponseBuilder toBuilder() => LoginResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is LoginResponse &&
        cartSessionId == other.cartSessionId &&
        channel == other.channel &&
        countryCode == other.countryCode &&
        customerId == other.customerId &&
        email == other.email &&
        emailExists == other.emailExists &&
        hasAddresses == other.hasAddresses &&
        isActiveAbandonedCartMerged == other.isActiveAbandonedCartMerged &&
        loginType == other.loginType &&
        mobile == other.mobile &&
        mobileNumber == other.mobileNumber &&
        sentAt == other.sentAt &&
        status == other.status;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, cartSessionId.hashCode);
    _$hash = $jc(_$hash, channel.hashCode);
    _$hash = $jc(_$hash, countryCode.hashCode);
    _$hash = $jc(_$hash, customerId.hashCode);
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, emailExists.hashCode);
    _$hash = $jc(_$hash, hasAddresses.hashCode);
    _$hash = $jc(_$hash, isActiveAbandonedCartMerged.hashCode);
    _$hash = $jc(_$hash, loginType.hashCode);
    _$hash = $jc(_$hash, mobile.hashCode);
    _$hash = $jc(_$hash, mobileNumber.hashCode);
    _$hash = $jc(_$hash, sentAt.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'LoginResponse')
          ..add('cartSessionId', cartSessionId)
          ..add('channel', channel)
          ..add('countryCode', countryCode)
          ..add('customerId', customerId)
          ..add('email', email)
          ..add('emailExists', emailExists)
          ..add('hasAddresses', hasAddresses)
          ..add('isActiveAbandonedCartMerged', isActiveAbandonedCartMerged)
          ..add('loginType', loginType)
          ..add('mobile', mobile)
          ..add('mobileNumber', mobileNumber)
          ..add('sentAt', sentAt)
          ..add('status', status))
        .toString();
  }
}

class LoginResponseBuilder
    implements Builder<LoginResponse, LoginResponseBuilder> {
  _$LoginResponse? _$v;

  String? _cartSessionId;
  String? get cartSessionId => _$this._cartSessionId;
  set cartSessionId(String? cartSessionId) =>
      _$this._cartSessionId = cartSessionId;

  LoginResponseChannelEnum? _channel;
  LoginResponseChannelEnum? get channel => _$this._channel;
  set channel(LoginResponseChannelEnum? channel) => _$this._channel = channel;

  String? _countryCode;
  String? get countryCode => _$this._countryCode;
  set countryCode(String? countryCode) => _$this._countryCode = countryCode;

  int? _customerId;
  int? get customerId => _$this._customerId;
  set customerId(int? customerId) => _$this._customerId = customerId;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  bool? _emailExists;
  bool? get emailExists => _$this._emailExists;
  set emailExists(bool? emailExists) => _$this._emailExists = emailExists;

  bool? _hasAddresses;
  bool? get hasAddresses => _$this._hasAddresses;
  set hasAddresses(bool? hasAddresses) => _$this._hasAddresses = hasAddresses;

  bool? _isActiveAbandonedCartMerged;
  bool? get isActiveAbandonedCartMerged => _$this._isActiveAbandonedCartMerged;
  set isActiveAbandonedCartMerged(bool? isActiveAbandonedCartMerged) =>
      _$this._isActiveAbandonedCartMerged = isActiveAbandonedCartMerged;

  JsonObject? _loginType;
  JsonObject? get loginType => _$this._loginType;
  set loginType(JsonObject? loginType) => _$this._loginType = loginType;

  String? _mobile;
  String? get mobile => _$this._mobile;
  set mobile(String? mobile) => _$this._mobile = mobile;

  String? _mobileNumber;
  String? get mobileNumber => _$this._mobileNumber;
  set mobileNumber(String? mobileNumber) => _$this._mobileNumber = mobileNumber;

  String? _sentAt;
  String? get sentAt => _$this._sentAt;
  set sentAt(String? sentAt) => _$this._sentAt = sentAt;

  JsonObject? _status;
  JsonObject? get status => _$this._status;
  set status(JsonObject? status) => _$this._status = status;

  LoginResponseBuilder() {
    LoginResponse._defaults(this);
  }

  LoginResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _cartSessionId = $v.cartSessionId;
      _channel = $v.channel;
      _countryCode = $v.countryCode;
      _customerId = $v.customerId;
      _email = $v.email;
      _emailExists = $v.emailExists;
      _hasAddresses = $v.hasAddresses;
      _isActiveAbandonedCartMerged = $v.isActiveAbandonedCartMerged;
      _loginType = $v.loginType;
      _mobile = $v.mobile;
      _mobileNumber = $v.mobileNumber;
      _sentAt = $v.sentAt;
      _status = $v.status;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(LoginResponse other) {
    _$v = other as _$LoginResponse;
  }

  @override
  void update(void Function(LoginResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  LoginResponse build() => _build();

  _$LoginResponse _build() {
    final _$result =
        _$v ??
        _$LoginResponse._(
          cartSessionId: cartSessionId,
          channel: channel,
          countryCode: countryCode,
          customerId: customerId,
          email: email,
          emailExists: emailExists,
          hasAddresses: hasAddresses,
          isActiveAbandonedCartMerged: isActiveAbandonedCartMerged,
          loginType: loginType,
          mobile: mobile,
          mobileNumber: mobileNumber,
          sentAt: sentAt,
          status: status,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
