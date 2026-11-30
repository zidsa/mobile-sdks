// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'moneyhash_status_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$MoneyhashStatusRequest extends MoneyhashStatusRequest {
  @override
  final String loyaltyProgram;

  factory _$MoneyhashStatusRequest([
    void Function(MoneyhashStatusRequestBuilder)? updates,
  ]) => (MoneyhashStatusRequestBuilder()..update(updates))._build();

  _$MoneyhashStatusRequest._({required this.loyaltyProgram}) : super._();
  @override
  MoneyhashStatusRequest rebuild(
    void Function(MoneyhashStatusRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  MoneyhashStatusRequestBuilder toBuilder() =>
      MoneyhashStatusRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is MoneyhashStatusRequest &&
        loyaltyProgram == other.loyaltyProgram;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, loyaltyProgram.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'MoneyhashStatusRequest',
    )..add('loyaltyProgram', loyaltyProgram)).toString();
  }
}

class MoneyhashStatusRequestBuilder
    implements Builder<MoneyhashStatusRequest, MoneyhashStatusRequestBuilder> {
  _$MoneyhashStatusRequest? _$v;

  String? _loyaltyProgram;
  String? get loyaltyProgram => _$this._loyaltyProgram;
  set loyaltyProgram(String? loyaltyProgram) =>
      _$this._loyaltyProgram = loyaltyProgram;

  MoneyhashStatusRequestBuilder() {
    MoneyhashStatusRequest._defaults(this);
  }

  MoneyhashStatusRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _loyaltyProgram = $v.loyaltyProgram;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(MoneyhashStatusRequest other) {
    _$v = other as _$MoneyhashStatusRequest;
  }

  @override
  void update(void Function(MoneyhashStatusRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  MoneyhashStatusRequest build() => _build();

  _$MoneyhashStatusRequest _build() {
    final _$result =
        _$v ??
        _$MoneyhashStatusRequest._(
          loyaltyProgram: BuiltValueNullFieldError.checkNotNull(
            loyaltyProgram,
            r'MoneyhashStatusRequest',
            'loyaltyProgram',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
