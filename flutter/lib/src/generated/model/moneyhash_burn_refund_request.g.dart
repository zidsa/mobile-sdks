// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'moneyhash_burn_refund_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$MoneyhashBurnRefundRequest extends MoneyhashBurnRefundRequest {
  @override
  final bool removeCartDiscount;
  @override
  final String usageId;

  factory _$MoneyhashBurnRefundRequest([
    void Function(MoneyhashBurnRefundRequestBuilder)? updates,
  ]) => (MoneyhashBurnRefundRequestBuilder()..update(updates))._build();

  _$MoneyhashBurnRefundRequest._({
    required this.removeCartDiscount,
    required this.usageId,
  }) : super._();
  @override
  MoneyhashBurnRefundRequest rebuild(
    void Function(MoneyhashBurnRefundRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  MoneyhashBurnRefundRequestBuilder toBuilder() =>
      MoneyhashBurnRefundRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is MoneyhashBurnRefundRequest &&
        removeCartDiscount == other.removeCartDiscount &&
        usageId == other.usageId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, removeCartDiscount.hashCode);
    _$hash = $jc(_$hash, usageId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'MoneyhashBurnRefundRequest')
          ..add('removeCartDiscount', removeCartDiscount)
          ..add('usageId', usageId))
        .toString();
  }
}

class MoneyhashBurnRefundRequestBuilder
    implements
        Builder<MoneyhashBurnRefundRequest, MoneyhashBurnRefundRequestBuilder> {
  _$MoneyhashBurnRefundRequest? _$v;

  bool? _removeCartDiscount;
  bool? get removeCartDiscount => _$this._removeCartDiscount;
  set removeCartDiscount(bool? removeCartDiscount) =>
      _$this._removeCartDiscount = removeCartDiscount;

  String? _usageId;
  String? get usageId => _$this._usageId;
  set usageId(String? usageId) => _$this._usageId = usageId;

  MoneyhashBurnRefundRequestBuilder() {
    MoneyhashBurnRefundRequest._defaults(this);
  }

  MoneyhashBurnRefundRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _removeCartDiscount = $v.removeCartDiscount;
      _usageId = $v.usageId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(MoneyhashBurnRefundRequest other) {
    _$v = other as _$MoneyhashBurnRefundRequest;
  }

  @override
  void update(void Function(MoneyhashBurnRefundRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  MoneyhashBurnRefundRequest build() => _build();

  _$MoneyhashBurnRefundRequest _build() {
    final _$result =
        _$v ??
        _$MoneyhashBurnRefundRequest._(
          removeCartDiscount: BuiltValueNullFieldError.checkNotNull(
            removeCartDiscount,
            r'MoneyhashBurnRefundRequest',
            'removeCartDiscount',
          ),
          usageId: BuiltValueNullFieldError.checkNotNull(
            usageId,
            r'MoneyhashBurnRefundRequest',
            'usageId',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
