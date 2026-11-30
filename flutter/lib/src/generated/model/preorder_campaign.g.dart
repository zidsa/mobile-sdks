// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'preorder_campaign.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PreorderCampaign extends PreorderCampaign {
  @override
  final JsonObject? cartRule;
  @override
  final String endDate;
  @override
  final String id;
  @override
  final String name;
  @override
  final String? orderStatusCode;
  @override
  final String? releaseNote;
  @override
  final bool? showCountdown;
  @override
  final PreorderSlot? slot;
  @override
  final String startDate;
  @override
  final PreorderStockBehavior? stockBehavior;

  factory _$PreorderCampaign([
    void Function(PreorderCampaignBuilder)? updates,
  ]) => (PreorderCampaignBuilder()..update(updates))._build();

  _$PreorderCampaign._({
    this.cartRule,
    required this.endDate,
    required this.id,
    required this.name,
    this.orderStatusCode,
    this.releaseNote,
    this.showCountdown,
    this.slot,
    required this.startDate,
    this.stockBehavior,
  }) : super._();
  @override
  PreorderCampaign rebuild(void Function(PreorderCampaignBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PreorderCampaignBuilder toBuilder() =>
      PreorderCampaignBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PreorderCampaign &&
        cartRule == other.cartRule &&
        endDate == other.endDate &&
        id == other.id &&
        name == other.name &&
        orderStatusCode == other.orderStatusCode &&
        releaseNote == other.releaseNote &&
        showCountdown == other.showCountdown &&
        slot == other.slot &&
        startDate == other.startDate &&
        stockBehavior == other.stockBehavior;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, cartRule.hashCode);
    _$hash = $jc(_$hash, endDate.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, orderStatusCode.hashCode);
    _$hash = $jc(_$hash, releaseNote.hashCode);
    _$hash = $jc(_$hash, showCountdown.hashCode);
    _$hash = $jc(_$hash, slot.hashCode);
    _$hash = $jc(_$hash, startDate.hashCode);
    _$hash = $jc(_$hash, stockBehavior.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PreorderCampaign')
          ..add('cartRule', cartRule)
          ..add('endDate', endDate)
          ..add('id', id)
          ..add('name', name)
          ..add('orderStatusCode', orderStatusCode)
          ..add('releaseNote', releaseNote)
          ..add('showCountdown', showCountdown)
          ..add('slot', slot)
          ..add('startDate', startDate)
          ..add('stockBehavior', stockBehavior))
        .toString();
  }
}

class PreorderCampaignBuilder
    implements Builder<PreorderCampaign, PreorderCampaignBuilder> {
  _$PreorderCampaign? _$v;

  JsonObject? _cartRule;
  JsonObject? get cartRule => _$this._cartRule;
  set cartRule(JsonObject? cartRule) => _$this._cartRule = cartRule;

  String? _endDate;
  String? get endDate => _$this._endDate;
  set endDate(String? endDate) => _$this._endDate = endDate;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _orderStatusCode;
  String? get orderStatusCode => _$this._orderStatusCode;
  set orderStatusCode(String? orderStatusCode) =>
      _$this._orderStatusCode = orderStatusCode;

  String? _releaseNote;
  String? get releaseNote => _$this._releaseNote;
  set releaseNote(String? releaseNote) => _$this._releaseNote = releaseNote;

  bool? _showCountdown;
  bool? get showCountdown => _$this._showCountdown;
  set showCountdown(bool? showCountdown) =>
      _$this._showCountdown = showCountdown;

  PreorderSlotBuilder? _slot;
  PreorderSlotBuilder get slot => _$this._slot ??= PreorderSlotBuilder();
  set slot(PreorderSlotBuilder? slot) => _$this._slot = slot;

  String? _startDate;
  String? get startDate => _$this._startDate;
  set startDate(String? startDate) => _$this._startDate = startDate;

  PreorderStockBehavior? _stockBehavior;
  PreorderStockBehavior? get stockBehavior => _$this._stockBehavior;
  set stockBehavior(PreorderStockBehavior? stockBehavior) =>
      _$this._stockBehavior = stockBehavior;

  PreorderCampaignBuilder() {
    PreorderCampaign._defaults(this);
  }

  PreorderCampaignBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _cartRule = $v.cartRule;
      _endDate = $v.endDate;
      _id = $v.id;
      _name = $v.name;
      _orderStatusCode = $v.orderStatusCode;
      _releaseNote = $v.releaseNote;
      _showCountdown = $v.showCountdown;
      _slot = $v.slot?.toBuilder();
      _startDate = $v.startDate;
      _stockBehavior = $v.stockBehavior;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PreorderCampaign other) {
    _$v = other as _$PreorderCampaign;
  }

  @override
  void update(void Function(PreorderCampaignBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PreorderCampaign build() => _build();

  _$PreorderCampaign _build() {
    _$PreorderCampaign _$result;
    try {
      _$result =
          _$v ??
          _$PreorderCampaign._(
            cartRule: cartRule,
            endDate: BuiltValueNullFieldError.checkNotNull(
              endDate,
              r'PreorderCampaign',
              'endDate',
            ),
            id: BuiltValueNullFieldError.checkNotNull(
              id,
              r'PreorderCampaign',
              'id',
            ),
            name: BuiltValueNullFieldError.checkNotNull(
              name,
              r'PreorderCampaign',
              'name',
            ),
            orderStatusCode: orderStatusCode,
            releaseNote: releaseNote,
            showCountdown: showCountdown,
            slot: _slot?.build(),
            startDate: BuiltValueNullFieldError.checkNotNull(
              startDate,
              r'PreorderCampaign',
              'startDate',
            ),
            stockBehavior: stockBehavior,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'slot';
        _slot?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'PreorderCampaign',
          _$failedField,
          e.toString(),
        );
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
