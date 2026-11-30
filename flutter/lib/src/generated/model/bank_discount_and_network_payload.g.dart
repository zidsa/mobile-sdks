// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bank_discount_and_network_payload.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BankDiscountAndNetworkPayload extends BankDiscountAndNetworkPayload {
  @override
  final String cardBin;
  @override
  final String cardNetwork;

  factory _$BankDiscountAndNetworkPayload([
    void Function(BankDiscountAndNetworkPayloadBuilder)? updates,
  ]) => (BankDiscountAndNetworkPayloadBuilder()..update(updates))._build();

  _$BankDiscountAndNetworkPayload._({
    required this.cardBin,
    required this.cardNetwork,
  }) : super._();
  @override
  BankDiscountAndNetworkPayload rebuild(
    void Function(BankDiscountAndNetworkPayloadBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  BankDiscountAndNetworkPayloadBuilder toBuilder() =>
      BankDiscountAndNetworkPayloadBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BankDiscountAndNetworkPayload &&
        cardBin == other.cardBin &&
        cardNetwork == other.cardNetwork;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, cardBin.hashCode);
    _$hash = $jc(_$hash, cardNetwork.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BankDiscountAndNetworkPayload')
          ..add('cardBin', cardBin)
          ..add('cardNetwork', cardNetwork))
        .toString();
  }
}

class BankDiscountAndNetworkPayloadBuilder
    implements
        Builder<
          BankDiscountAndNetworkPayload,
          BankDiscountAndNetworkPayloadBuilder
        > {
  _$BankDiscountAndNetworkPayload? _$v;

  String? _cardBin;
  String? get cardBin => _$this._cardBin;
  set cardBin(String? cardBin) => _$this._cardBin = cardBin;

  String? _cardNetwork;
  String? get cardNetwork => _$this._cardNetwork;
  set cardNetwork(String? cardNetwork) => _$this._cardNetwork = cardNetwork;

  BankDiscountAndNetworkPayloadBuilder() {
    BankDiscountAndNetworkPayload._defaults(this);
  }

  BankDiscountAndNetworkPayloadBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _cardBin = $v.cardBin;
      _cardNetwork = $v.cardNetwork;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BankDiscountAndNetworkPayload other) {
    _$v = other as _$BankDiscountAndNetworkPayload;
  }

  @override
  void update(void Function(BankDiscountAndNetworkPayloadBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BankDiscountAndNetworkPayload build() => _build();

  _$BankDiscountAndNetworkPayload _build() {
    final _$result =
        _$v ??
        _$BankDiscountAndNetworkPayload._(
          cardBin: BuiltValueNullFieldError.checkNotNull(
            cardBin,
            r'BankDiscountAndNetworkPayload',
            'cardBin',
          ),
          cardNetwork: BuiltValueNullFieldError.checkNotNull(
            cardNetwork,
            r'BankDiscountAndNetworkPayload',
            'cardNetwork',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
