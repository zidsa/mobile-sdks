// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'body_upload_transaction_slip_orders_order_code_transaction_slip_post.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BodyUploadTransactionSlipOrdersOrderCodeTransactionSlipPost
    extends BodyUploadTransactionSlipOrdersOrderCodeTransactionSlipPost {
  @override
  final String senderName;
  @override
  final String storeBankId;
  @override
  final String transactionSlip;

  factory _$BodyUploadTransactionSlipOrdersOrderCodeTransactionSlipPost([
    void Function(
      BodyUploadTransactionSlipOrdersOrderCodeTransactionSlipPostBuilder,
    )?
    updates,
  ]) =>
      (BodyUploadTransactionSlipOrdersOrderCodeTransactionSlipPostBuilder()
            ..update(updates))
          ._build();

  _$BodyUploadTransactionSlipOrdersOrderCodeTransactionSlipPost._({
    required this.senderName,
    required this.storeBankId,
    required this.transactionSlip,
  }) : super._();
  @override
  BodyUploadTransactionSlipOrdersOrderCodeTransactionSlipPost rebuild(
    void Function(
      BodyUploadTransactionSlipOrdersOrderCodeTransactionSlipPostBuilder,
    )
    updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  BodyUploadTransactionSlipOrdersOrderCodeTransactionSlipPostBuilder
  toBuilder() =>
      BodyUploadTransactionSlipOrdersOrderCodeTransactionSlipPostBuilder()
        ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other
            is BodyUploadTransactionSlipOrdersOrderCodeTransactionSlipPost &&
        senderName == other.senderName &&
        storeBankId == other.storeBankId &&
        transactionSlip == other.transactionSlip;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, senderName.hashCode);
    _$hash = $jc(_$hash, storeBankId.hashCode);
    _$hash = $jc(_$hash, transactionSlip.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'BodyUploadTransactionSlipOrdersOrderCodeTransactionSlipPost',
          )
          ..add('senderName', senderName)
          ..add('storeBankId', storeBankId)
          ..add('transactionSlip', transactionSlip))
        .toString();
  }
}

class BodyUploadTransactionSlipOrdersOrderCodeTransactionSlipPostBuilder
    implements
        Builder<
          BodyUploadTransactionSlipOrdersOrderCodeTransactionSlipPost,
          BodyUploadTransactionSlipOrdersOrderCodeTransactionSlipPostBuilder
        > {
  _$BodyUploadTransactionSlipOrdersOrderCodeTransactionSlipPost? _$v;

  String? _senderName;
  String? get senderName => _$this._senderName;
  set senderName(String? senderName) => _$this._senderName = senderName;

  String? _storeBankId;
  String? get storeBankId => _$this._storeBankId;
  set storeBankId(String? storeBankId) => _$this._storeBankId = storeBankId;

  String? _transactionSlip;
  String? get transactionSlip => _$this._transactionSlip;
  set transactionSlip(String? transactionSlip) =>
      _$this._transactionSlip = transactionSlip;

  BodyUploadTransactionSlipOrdersOrderCodeTransactionSlipPostBuilder() {
    BodyUploadTransactionSlipOrdersOrderCodeTransactionSlipPost._defaults(this);
  }

  BodyUploadTransactionSlipOrdersOrderCodeTransactionSlipPostBuilder
  get _$this {
    final $v = _$v;
    if ($v != null) {
      _senderName = $v.senderName;
      _storeBankId = $v.storeBankId;
      _transactionSlip = $v.transactionSlip;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(
    BodyUploadTransactionSlipOrdersOrderCodeTransactionSlipPost other,
  ) {
    _$v =
        other as _$BodyUploadTransactionSlipOrdersOrderCodeTransactionSlipPost;
  }

  @override
  void update(
    void Function(
      BodyUploadTransactionSlipOrdersOrderCodeTransactionSlipPostBuilder,
    )?
    updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  BodyUploadTransactionSlipOrdersOrderCodeTransactionSlipPost build() =>
      _build();

  _$BodyUploadTransactionSlipOrdersOrderCodeTransactionSlipPost _build() {
    final _$result =
        _$v ??
        _$BodyUploadTransactionSlipOrdersOrderCodeTransactionSlipPost._(
          senderName: BuiltValueNullFieldError.checkNotNull(
            senderName,
            r'BodyUploadTransactionSlipOrdersOrderCodeTransactionSlipPost',
            'senderName',
          ),
          storeBankId: BuiltValueNullFieldError.checkNotNull(
            storeBankId,
            r'BodyUploadTransactionSlipOrdersOrderCodeTransactionSlipPost',
            'storeBankId',
          ),
          transactionSlip: BuiltValueNullFieldError.checkNotNull(
            transactionSlip,
            r'BodyUploadTransactionSlipOrdersOrderCodeTransactionSlipPost',
            'transactionSlip',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
