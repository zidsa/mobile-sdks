// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gift_card_details.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$GiftCardDetails extends GiftCardDetails {
  @override
  final String? cardCartProductId;
  @override
  final String? cardDesign;
  @override
  final String? cardProductId;
  @override
  final String? giftMessage;
  @override
  final String? mediaLink;
  @override
  final String? receiverName;
  @override
  final String? senderName;

  factory _$GiftCardDetails([void Function(GiftCardDetailsBuilder)? updates]) =>
      (GiftCardDetailsBuilder()..update(updates))._build();

  _$GiftCardDetails._({
    this.cardCartProductId,
    this.cardDesign,
    this.cardProductId,
    this.giftMessage,
    this.mediaLink,
    this.receiverName,
    this.senderName,
  }) : super._();
  @override
  GiftCardDetails rebuild(void Function(GiftCardDetailsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GiftCardDetailsBuilder toBuilder() => GiftCardDetailsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GiftCardDetails &&
        cardCartProductId == other.cardCartProductId &&
        cardDesign == other.cardDesign &&
        cardProductId == other.cardProductId &&
        giftMessage == other.giftMessage &&
        mediaLink == other.mediaLink &&
        receiverName == other.receiverName &&
        senderName == other.senderName;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, cardCartProductId.hashCode);
    _$hash = $jc(_$hash, cardDesign.hashCode);
    _$hash = $jc(_$hash, cardProductId.hashCode);
    _$hash = $jc(_$hash, giftMessage.hashCode);
    _$hash = $jc(_$hash, mediaLink.hashCode);
    _$hash = $jc(_$hash, receiverName.hashCode);
    _$hash = $jc(_$hash, senderName.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GiftCardDetails')
          ..add('cardCartProductId', cardCartProductId)
          ..add('cardDesign', cardDesign)
          ..add('cardProductId', cardProductId)
          ..add('giftMessage', giftMessage)
          ..add('mediaLink', mediaLink)
          ..add('receiverName', receiverName)
          ..add('senderName', senderName))
        .toString();
  }
}

class GiftCardDetailsBuilder
    implements Builder<GiftCardDetails, GiftCardDetailsBuilder> {
  _$GiftCardDetails? _$v;

  String? _cardCartProductId;
  String? get cardCartProductId => _$this._cardCartProductId;
  set cardCartProductId(String? cardCartProductId) =>
      _$this._cardCartProductId = cardCartProductId;

  String? _cardDesign;
  String? get cardDesign => _$this._cardDesign;
  set cardDesign(String? cardDesign) => _$this._cardDesign = cardDesign;

  String? _cardProductId;
  String? get cardProductId => _$this._cardProductId;
  set cardProductId(String? cardProductId) =>
      _$this._cardProductId = cardProductId;

  String? _giftMessage;
  String? get giftMessage => _$this._giftMessage;
  set giftMessage(String? giftMessage) => _$this._giftMessage = giftMessage;

  String? _mediaLink;
  String? get mediaLink => _$this._mediaLink;
  set mediaLink(String? mediaLink) => _$this._mediaLink = mediaLink;

  String? _receiverName;
  String? get receiverName => _$this._receiverName;
  set receiverName(String? receiverName) => _$this._receiverName = receiverName;

  String? _senderName;
  String? get senderName => _$this._senderName;
  set senderName(String? senderName) => _$this._senderName = senderName;

  GiftCardDetailsBuilder() {
    GiftCardDetails._defaults(this);
  }

  GiftCardDetailsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _cardCartProductId = $v.cardCartProductId;
      _cardDesign = $v.cardDesign;
      _cardProductId = $v.cardProductId;
      _giftMessage = $v.giftMessage;
      _mediaLink = $v.mediaLink;
      _receiverName = $v.receiverName;
      _senderName = $v.senderName;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GiftCardDetails other) {
    _$v = other as _$GiftCardDetails;
  }

  @override
  void update(void Function(GiftCardDetailsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GiftCardDetails build() => _build();

  _$GiftCardDetails _build() {
    final _$result =
        _$v ??
        _$GiftCardDetails._(
          cardCartProductId: cardCartProductId,
          cardDesign: cardDesign,
          cardProductId: cardProductId,
          giftMessage: giftMessage,
          mediaLink: mediaLink,
          receiverName: receiverName,
          senderName: senderName,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
