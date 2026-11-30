// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'register_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const RegisterResponseChannelEnum _$registerResponseChannelEnum_sms =
    const RegisterResponseChannelEnum._('sms');
const RegisterResponseChannelEnum _$registerResponseChannelEnum_email =
    const RegisterResponseChannelEnum._('email');
const RegisterResponseChannelEnum _$registerResponseChannelEnum_whatsapp =
    const RegisterResponseChannelEnum._('whatsapp');

RegisterResponseChannelEnum _$registerResponseChannelEnumValueOf(String name) {
  switch (name) {
    case 'sms':
      return _$registerResponseChannelEnum_sms;
    case 'email':
      return _$registerResponseChannelEnum_email;
    case 'whatsapp':
      return _$registerResponseChannelEnum_whatsapp;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<RegisterResponseChannelEnum>
_$registerResponseChannelEnumValues =
    BuiltSet<RegisterResponseChannelEnum>(const <RegisterResponseChannelEnum>[
      _$registerResponseChannelEnum_sms,
      _$registerResponseChannelEnum_email,
      _$registerResponseChannelEnum_whatsapp,
    ]);

const RegisterResponseLoginTypeEnum _$registerResponseLoginTypeEnum_signup =
    const RegisterResponseLoginTypeEnum._('signup');
const RegisterResponseLoginTypeEnum _$registerResponseLoginTypeEnum_signin =
    const RegisterResponseLoginTypeEnum._('signin');
const RegisterResponseLoginTypeEnum
_$registerResponseLoginTypeEnum_emailSignin =
    const RegisterResponseLoginTypeEnum._('emailSignin');

RegisterResponseLoginTypeEnum _$registerResponseLoginTypeEnumValueOf(
  String name,
) {
  switch (name) {
    case 'signup':
      return _$registerResponseLoginTypeEnum_signup;
    case 'signin':
      return _$registerResponseLoginTypeEnum_signin;
    case 'emailSignin':
      return _$registerResponseLoginTypeEnum_emailSignin;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<RegisterResponseLoginTypeEnum>
_$registerResponseLoginTypeEnumValues = BuiltSet<RegisterResponseLoginTypeEnum>(
  const <RegisterResponseLoginTypeEnum>[
    _$registerResponseLoginTypeEnum_signup,
    _$registerResponseLoginTypeEnum_signin,
    _$registerResponseLoginTypeEnum_emailSignin,
  ],
);

const RegisterResponseStatusEnum
_$registerResponseStatusEnum_registrationSuccessVerificationSent =
    const RegisterResponseStatusEnum._('registrationSuccessVerificationSent');
const RegisterResponseStatusEnum
_$registerResponseStatusEnum_registrationSuccessEmailVerificationSent =
    const RegisterResponseStatusEnum._(
      'registrationSuccessEmailVerificationSent',
    );
const RegisterResponseStatusEnum _$registerResponseStatusEnum_signupFailed =
    const RegisterResponseStatusEnum._('signupFailed');

RegisterResponseStatusEnum _$registerResponseStatusEnumValueOf(String name) {
  switch (name) {
    case 'registrationSuccessVerificationSent':
      return _$registerResponseStatusEnum_registrationSuccessVerificationSent;
    case 'registrationSuccessEmailVerificationSent':
      return _$registerResponseStatusEnum_registrationSuccessEmailVerificationSent;
    case 'signupFailed':
      return _$registerResponseStatusEnum_signupFailed;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<RegisterResponseStatusEnum> _$registerResponseStatusEnumValues =
    BuiltSet<RegisterResponseStatusEnum>(const <RegisterResponseStatusEnum>[
      _$registerResponseStatusEnum_registrationSuccessVerificationSent,
      _$registerResponseStatusEnum_registrationSuccessEmailVerificationSent,
      _$registerResponseStatusEnum_signupFailed,
    ]);

Serializer<RegisterResponseChannelEnum>
_$registerResponseChannelEnumSerializer =
    _$RegisterResponseChannelEnumSerializer();
Serializer<RegisterResponseLoginTypeEnum>
_$registerResponseLoginTypeEnumSerializer =
    _$RegisterResponseLoginTypeEnumSerializer();
Serializer<RegisterResponseStatusEnum> _$registerResponseStatusEnumSerializer =
    _$RegisterResponseStatusEnumSerializer();

class _$RegisterResponseChannelEnumSerializer
    implements PrimitiveSerializer<RegisterResponseChannelEnum> {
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
  final Iterable<Type> types = const <Type>[RegisterResponseChannelEnum];
  @override
  final String wireName = 'RegisterResponseChannelEnum';

  @override
  Object serialize(
    Serializers serializers,
    RegisterResponseChannelEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  RegisterResponseChannelEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => RegisterResponseChannelEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$RegisterResponseLoginTypeEnumSerializer
    implements PrimitiveSerializer<RegisterResponseLoginTypeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'signup': 'signup',
    'signin': 'signin',
    'emailSignin': 'email_signin',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'signup': 'signup',
    'signin': 'signin',
    'email_signin': 'emailSignin',
  };

  @override
  final Iterable<Type> types = const <Type>[RegisterResponseLoginTypeEnum];
  @override
  final String wireName = 'RegisterResponseLoginTypeEnum';

  @override
  Object serialize(
    Serializers serializers,
    RegisterResponseLoginTypeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  RegisterResponseLoginTypeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => RegisterResponseLoginTypeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$RegisterResponseStatusEnumSerializer
    implements PrimitiveSerializer<RegisterResponseStatusEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'registrationSuccessVerificationSent':
        'registration_success_verification_sent',
    'registrationSuccessEmailVerificationSent':
        'registration_success_email_verification_sent',
    'signupFailed': 'signup_failed',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'registration_success_verification_sent':
        'registrationSuccessVerificationSent',
    'registration_success_email_verification_sent':
        'registrationSuccessEmailVerificationSent',
    'signup_failed': 'signupFailed',
  };

  @override
  final Iterable<Type> types = const <Type>[RegisterResponseStatusEnum];
  @override
  final String wireName = 'RegisterResponseStatusEnum';

  @override
  Object serialize(
    Serializers serializers,
    RegisterResponseStatusEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  RegisterResponseStatusEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => RegisterResponseStatusEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$RegisterResponse extends RegisterResponse {
  @override
  final RegisterResponseChannelEnum? channel;
  @override
  final int? customerId;
  @override
  final String? emailHidden;
  @override
  final RegisterResponseLoginTypeEnum loginType;
  @override
  final String? mobile;
  @override
  final RegisterResponseStatusEnum status;

  factory _$RegisterResponse([
    void Function(RegisterResponseBuilder)? updates,
  ]) => (RegisterResponseBuilder()..update(updates))._build();

  _$RegisterResponse._({
    this.channel,
    this.customerId,
    this.emailHidden,
    required this.loginType,
    this.mobile,
    required this.status,
  }) : super._();
  @override
  RegisterResponse rebuild(void Function(RegisterResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RegisterResponseBuilder toBuilder() =>
      RegisterResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RegisterResponse &&
        channel == other.channel &&
        customerId == other.customerId &&
        emailHidden == other.emailHidden &&
        loginType == other.loginType &&
        mobile == other.mobile &&
        status == other.status;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, channel.hashCode);
    _$hash = $jc(_$hash, customerId.hashCode);
    _$hash = $jc(_$hash, emailHidden.hashCode);
    _$hash = $jc(_$hash, loginType.hashCode);
    _$hash = $jc(_$hash, mobile.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RegisterResponse')
          ..add('channel', channel)
          ..add('customerId', customerId)
          ..add('emailHidden', emailHidden)
          ..add('loginType', loginType)
          ..add('mobile', mobile)
          ..add('status', status))
        .toString();
  }
}

class RegisterResponseBuilder
    implements Builder<RegisterResponse, RegisterResponseBuilder> {
  _$RegisterResponse? _$v;

  RegisterResponseChannelEnum? _channel;
  RegisterResponseChannelEnum? get channel => _$this._channel;
  set channel(RegisterResponseChannelEnum? channel) =>
      _$this._channel = channel;

  int? _customerId;
  int? get customerId => _$this._customerId;
  set customerId(int? customerId) => _$this._customerId = customerId;

  String? _emailHidden;
  String? get emailHidden => _$this._emailHidden;
  set emailHidden(String? emailHidden) => _$this._emailHidden = emailHidden;

  RegisterResponseLoginTypeEnum? _loginType;
  RegisterResponseLoginTypeEnum? get loginType => _$this._loginType;
  set loginType(RegisterResponseLoginTypeEnum? loginType) =>
      _$this._loginType = loginType;

  String? _mobile;
  String? get mobile => _$this._mobile;
  set mobile(String? mobile) => _$this._mobile = mobile;

  RegisterResponseStatusEnum? _status;
  RegisterResponseStatusEnum? get status => _$this._status;
  set status(RegisterResponseStatusEnum? status) => _$this._status = status;

  RegisterResponseBuilder() {
    RegisterResponse._defaults(this);
  }

  RegisterResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _channel = $v.channel;
      _customerId = $v.customerId;
      _emailHidden = $v.emailHidden;
      _loginType = $v.loginType;
      _mobile = $v.mobile;
      _status = $v.status;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RegisterResponse other) {
    _$v = other as _$RegisterResponse;
  }

  @override
  void update(void Function(RegisterResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RegisterResponse build() => _build();

  _$RegisterResponse _build() {
    final _$result =
        _$v ??
        _$RegisterResponse._(
          channel: channel,
          customerId: customerId,
          emailHidden: emailHidden,
          loginType: BuiltValueNullFieldError.checkNotNull(
            loginType,
            r'RegisterResponse',
            'loginType',
          ),
          mobile: mobile,
          status: BuiltValueNullFieldError.checkNotNull(
            status,
            r'RegisterResponse',
            'status',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
