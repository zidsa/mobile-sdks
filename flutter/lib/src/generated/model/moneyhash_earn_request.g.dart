// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'moneyhash_earn_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$MoneyhashEarnRequest extends MoneyhashEarnRequest {
  @override
  final String loyaltyProgram;
  @override
  final String mobileWalletNumber;

  factory _$MoneyhashEarnRequest([
    void Function(MoneyhashEarnRequestBuilder)? updates,
  ]) => (MoneyhashEarnRequestBuilder()..update(updates))._build();

  _$MoneyhashEarnRequest._({
    required this.loyaltyProgram,
    required this.mobileWalletNumber,
  }) : super._();
  @override
  MoneyhashEarnRequest rebuild(
    void Function(MoneyhashEarnRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  MoneyhashEarnRequestBuilder toBuilder() =>
      MoneyhashEarnRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is MoneyhashEarnRequest &&
        loyaltyProgram == other.loyaltyProgram &&
        mobileWalletNumber == other.mobileWalletNumber;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, loyaltyProgram.hashCode);
    _$hash = $jc(_$hash, mobileWalletNumber.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'MoneyhashEarnRequest')
          ..add('loyaltyProgram', loyaltyProgram)
          ..add('mobileWalletNumber', mobileWalletNumber))
        .toString();
  }
}

class MoneyhashEarnRequestBuilder
    implements Builder<MoneyhashEarnRequest, MoneyhashEarnRequestBuilder> {
  _$MoneyhashEarnRequest? _$v;

  String? _loyaltyProgram;
  String? get loyaltyProgram => _$this._loyaltyProgram;
  set loyaltyProgram(String? loyaltyProgram) =>
      _$this._loyaltyProgram = loyaltyProgram;

  String? _mobileWalletNumber;
  String? get mobileWalletNumber => _$this._mobileWalletNumber;
  set mobileWalletNumber(String? mobileWalletNumber) =>
      _$this._mobileWalletNumber = mobileWalletNumber;

  MoneyhashEarnRequestBuilder() {
    MoneyhashEarnRequest._defaults(this);
  }

  MoneyhashEarnRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _loyaltyProgram = $v.loyaltyProgram;
      _mobileWalletNumber = $v.mobileWalletNumber;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(MoneyhashEarnRequest other) {
    _$v = other as _$MoneyhashEarnRequest;
  }

  @override
  void update(void Function(MoneyhashEarnRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  MoneyhashEarnRequest build() => _build();

  _$MoneyhashEarnRequest _build() {
    final _$result =
        _$v ??
        _$MoneyhashEarnRequest._(
          loyaltyProgram: BuiltValueNullFieldError.checkNotNull(
            loyaltyProgram,
            r'MoneyhashEarnRequest',
            'loyaltyProgram',
          ),
          mobileWalletNumber: BuiltValueNullFieldError.checkNotNull(
            mobileWalletNumber,
            r'MoneyhashEarnRequest',
            'mobileWalletNumber',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
