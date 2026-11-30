// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'moneyhash_earn_preview_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$MoneyhashEarnPreviewRequest extends MoneyhashEarnPreviewRequest {
  @override
  final String loyaltyProgram;
  @override
  final String mobileWalletNumber;

  factory _$MoneyhashEarnPreviewRequest([
    void Function(MoneyhashEarnPreviewRequestBuilder)? updates,
  ]) => (MoneyhashEarnPreviewRequestBuilder()..update(updates))._build();

  _$MoneyhashEarnPreviewRequest._({
    required this.loyaltyProgram,
    required this.mobileWalletNumber,
  }) : super._();
  @override
  MoneyhashEarnPreviewRequest rebuild(
    void Function(MoneyhashEarnPreviewRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  MoneyhashEarnPreviewRequestBuilder toBuilder() =>
      MoneyhashEarnPreviewRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is MoneyhashEarnPreviewRequest &&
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
    return (newBuiltValueToStringHelper(r'MoneyhashEarnPreviewRequest')
          ..add('loyaltyProgram', loyaltyProgram)
          ..add('mobileWalletNumber', mobileWalletNumber))
        .toString();
  }
}

class MoneyhashEarnPreviewRequestBuilder
    implements
        Builder<
          MoneyhashEarnPreviewRequest,
          MoneyhashEarnPreviewRequestBuilder
        > {
  _$MoneyhashEarnPreviewRequest? _$v;

  String? _loyaltyProgram;
  String? get loyaltyProgram => _$this._loyaltyProgram;
  set loyaltyProgram(String? loyaltyProgram) =>
      _$this._loyaltyProgram = loyaltyProgram;

  String? _mobileWalletNumber;
  String? get mobileWalletNumber => _$this._mobileWalletNumber;
  set mobileWalletNumber(String? mobileWalletNumber) =>
      _$this._mobileWalletNumber = mobileWalletNumber;

  MoneyhashEarnPreviewRequestBuilder() {
    MoneyhashEarnPreviewRequest._defaults(this);
  }

  MoneyhashEarnPreviewRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _loyaltyProgram = $v.loyaltyProgram;
      _mobileWalletNumber = $v.mobileWalletNumber;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(MoneyhashEarnPreviewRequest other) {
    _$v = other as _$MoneyhashEarnPreviewRequest;
  }

  @override
  void update(void Function(MoneyhashEarnPreviewRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  MoneyhashEarnPreviewRequest build() => _build();

  _$MoneyhashEarnPreviewRequest _build() {
    final _$result =
        _$v ??
        _$MoneyhashEarnPreviewRequest._(
          loyaltyProgram: BuiltValueNullFieldError.checkNotNull(
            loyaltyProgram,
            r'MoneyhashEarnPreviewRequest',
            'loyaltyProgram',
          ),
          mobileWalletNumber: BuiltValueNullFieldError.checkNotNull(
            mobileWalletNumber,
            r'MoneyhashEarnPreviewRequest',
            'mobileWalletNumber',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
