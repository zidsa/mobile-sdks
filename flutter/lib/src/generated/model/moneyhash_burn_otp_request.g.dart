// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'moneyhash_burn_otp_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$MoneyhashBurnOTPRequest extends MoneyhashBurnOTPRequest {
  @override
  final String otp;
  @override
  final String usageId;

  factory _$MoneyhashBurnOTPRequest([
    void Function(MoneyhashBurnOTPRequestBuilder)? updates,
  ]) => (MoneyhashBurnOTPRequestBuilder()..update(updates))._build();

  _$MoneyhashBurnOTPRequest._({required this.otp, required this.usageId})
    : super._();
  @override
  MoneyhashBurnOTPRequest rebuild(
    void Function(MoneyhashBurnOTPRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  MoneyhashBurnOTPRequestBuilder toBuilder() =>
      MoneyhashBurnOTPRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is MoneyhashBurnOTPRequest &&
        otp == other.otp &&
        usageId == other.usageId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, otp.hashCode);
    _$hash = $jc(_$hash, usageId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'MoneyhashBurnOTPRequest')
          ..add('otp', otp)
          ..add('usageId', usageId))
        .toString();
  }
}

class MoneyhashBurnOTPRequestBuilder
    implements
        Builder<MoneyhashBurnOTPRequest, MoneyhashBurnOTPRequestBuilder> {
  _$MoneyhashBurnOTPRequest? _$v;

  String? _otp;
  String? get otp => _$this._otp;
  set otp(String? otp) => _$this._otp = otp;

  String? _usageId;
  String? get usageId => _$this._usageId;
  set usageId(String? usageId) => _$this._usageId = usageId;

  MoneyhashBurnOTPRequestBuilder() {
    MoneyhashBurnOTPRequest._defaults(this);
  }

  MoneyhashBurnOTPRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _otp = $v.otp;
      _usageId = $v.usageId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(MoneyhashBurnOTPRequest other) {
    _$v = other as _$MoneyhashBurnOTPRequest;
  }

  @override
  void update(void Function(MoneyhashBurnOTPRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  MoneyhashBurnOTPRequest build() => _build();

  _$MoneyhashBurnOTPRequest _build() {
    final _$result =
        _$v ??
        _$MoneyhashBurnOTPRequest._(
          otp: BuiltValueNullFieldError.checkNotNull(
            otp,
            r'MoneyhashBurnOTPRequest',
            'otp',
          ),
          usageId: BuiltValueNullFieldError.checkNotNull(
            usageId,
            r'MoneyhashBurnOTPRequest',
            'usageId',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
