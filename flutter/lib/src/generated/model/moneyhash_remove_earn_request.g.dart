// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'moneyhash_remove_earn_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$MoneyhashRemoveEarnRequest extends MoneyhashRemoveEarnRequest {
  @override
  final String loyaltyProgram;
  @override
  final String mobileWalletNumber;
  @override
  final bool remove;
  @override
  final String usageId;

  factory _$MoneyhashRemoveEarnRequest([
    void Function(MoneyhashRemoveEarnRequestBuilder)? updates,
  ]) => (MoneyhashRemoveEarnRequestBuilder()..update(updates))._build();

  _$MoneyhashRemoveEarnRequest._({
    required this.loyaltyProgram,
    required this.mobileWalletNumber,
    required this.remove,
    required this.usageId,
  }) : super._();
  @override
  MoneyhashRemoveEarnRequest rebuild(
    void Function(MoneyhashRemoveEarnRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  MoneyhashRemoveEarnRequestBuilder toBuilder() =>
      MoneyhashRemoveEarnRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is MoneyhashRemoveEarnRequest &&
        loyaltyProgram == other.loyaltyProgram &&
        mobileWalletNumber == other.mobileWalletNumber &&
        remove == other.remove &&
        usageId == other.usageId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, loyaltyProgram.hashCode);
    _$hash = $jc(_$hash, mobileWalletNumber.hashCode);
    _$hash = $jc(_$hash, remove.hashCode);
    _$hash = $jc(_$hash, usageId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'MoneyhashRemoveEarnRequest')
          ..add('loyaltyProgram', loyaltyProgram)
          ..add('mobileWalletNumber', mobileWalletNumber)
          ..add('remove', remove)
          ..add('usageId', usageId))
        .toString();
  }
}

class MoneyhashRemoveEarnRequestBuilder
    implements
        Builder<MoneyhashRemoveEarnRequest, MoneyhashRemoveEarnRequestBuilder> {
  _$MoneyhashRemoveEarnRequest? _$v;

  String? _loyaltyProgram;
  String? get loyaltyProgram => _$this._loyaltyProgram;
  set loyaltyProgram(String? loyaltyProgram) =>
      _$this._loyaltyProgram = loyaltyProgram;

  String? _mobileWalletNumber;
  String? get mobileWalletNumber => _$this._mobileWalletNumber;
  set mobileWalletNumber(String? mobileWalletNumber) =>
      _$this._mobileWalletNumber = mobileWalletNumber;

  bool? _remove;
  bool? get remove => _$this._remove;
  set remove(bool? remove) => _$this._remove = remove;

  String? _usageId;
  String? get usageId => _$this._usageId;
  set usageId(String? usageId) => _$this._usageId = usageId;

  MoneyhashRemoveEarnRequestBuilder() {
    MoneyhashRemoveEarnRequest._defaults(this);
  }

  MoneyhashRemoveEarnRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _loyaltyProgram = $v.loyaltyProgram;
      _mobileWalletNumber = $v.mobileWalletNumber;
      _remove = $v.remove;
      _usageId = $v.usageId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(MoneyhashRemoveEarnRequest other) {
    _$v = other as _$MoneyhashRemoveEarnRequest;
  }

  @override
  void update(void Function(MoneyhashRemoveEarnRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  MoneyhashRemoveEarnRequest build() => _build();

  _$MoneyhashRemoveEarnRequest _build() {
    final _$result =
        _$v ??
        _$MoneyhashRemoveEarnRequest._(
          loyaltyProgram: BuiltValueNullFieldError.checkNotNull(
            loyaltyProgram,
            r'MoneyhashRemoveEarnRequest',
            'loyaltyProgram',
          ),
          mobileWalletNumber: BuiltValueNullFieldError.checkNotNull(
            mobileWalletNumber,
            r'MoneyhashRemoveEarnRequest',
            'mobileWalletNumber',
          ),
          remove: BuiltValueNullFieldError.checkNotNull(
            remove,
            r'MoneyhashRemoveEarnRequest',
            'remove',
          ),
          usageId: BuiltValueNullFieldError.checkNotNull(
            usageId,
            r'MoneyhashRemoveEarnRequest',
            'usageId',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
