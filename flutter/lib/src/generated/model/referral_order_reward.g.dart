// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'referral_order_reward.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ReferralOrderRewardStatusEnum _$referralOrderRewardStatusEnum_earned =
    const ReferralOrderRewardStatusEnum._('earned');
const ReferralOrderRewardStatusEnum _$referralOrderRewardStatusEnum_pending =
    const ReferralOrderRewardStatusEnum._('pending');

ReferralOrderRewardStatusEnum _$referralOrderRewardStatusEnumValueOf(
  String name,
) {
  switch (name) {
    case 'earned':
      return _$referralOrderRewardStatusEnum_earned;
    case 'pending':
      return _$referralOrderRewardStatusEnum_pending;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ReferralOrderRewardStatusEnum>
_$referralOrderRewardStatusEnumValues = BuiltSet<ReferralOrderRewardStatusEnum>(
  const <ReferralOrderRewardStatusEnum>[
    _$referralOrderRewardStatusEnum_earned,
    _$referralOrderRewardStatusEnum_pending,
  ],
);

Serializer<ReferralOrderRewardStatusEnum>
_$referralOrderRewardStatusEnumSerializer =
    _$ReferralOrderRewardStatusEnumSerializer();

class _$ReferralOrderRewardStatusEnumSerializer
    implements PrimitiveSerializer<ReferralOrderRewardStatusEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'earned': 'earned',
    'pending': 'pending',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'earned': 'earned',
    'pending': 'pending',
  };

  @override
  final Iterable<Type> types = const <Type>[ReferralOrderRewardStatusEnum];
  @override
  final String wireName = 'ReferralOrderRewardStatusEnum';

  @override
  Object serialize(
    Serializers serializers,
    ReferralOrderRewardStatusEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  ReferralOrderRewardStatusEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => ReferralOrderRewardStatusEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$ReferralOrderReward extends ReferralOrderReward {
  @override
  final String amount;
  @override
  final String currencyCode;
  @override
  final DateTime? expiresAt;
  @override
  final int? points;
  @override
  final ReferralOrderRewardStatusEnum status;
  @override
  final String type;

  factory _$ReferralOrderReward([
    void Function(ReferralOrderRewardBuilder)? updates,
  ]) => (ReferralOrderRewardBuilder()..update(updates))._build();

  _$ReferralOrderReward._({
    required this.amount,
    required this.currencyCode,
    this.expiresAt,
    this.points,
    required this.status,
    required this.type,
  }) : super._();
  @override
  ReferralOrderReward rebuild(
    void Function(ReferralOrderRewardBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ReferralOrderRewardBuilder toBuilder() =>
      ReferralOrderRewardBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ReferralOrderReward &&
        amount == other.amount &&
        currencyCode == other.currencyCode &&
        expiresAt == other.expiresAt &&
        points == other.points &&
        status == other.status &&
        type == other.type;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, amount.hashCode);
    _$hash = $jc(_$hash, currencyCode.hashCode);
    _$hash = $jc(_$hash, expiresAt.hashCode);
    _$hash = $jc(_$hash, points.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ReferralOrderReward')
          ..add('amount', amount)
          ..add('currencyCode', currencyCode)
          ..add('expiresAt', expiresAt)
          ..add('points', points)
          ..add('status', status)
          ..add('type', type))
        .toString();
  }
}

class ReferralOrderRewardBuilder
    implements Builder<ReferralOrderReward, ReferralOrderRewardBuilder> {
  _$ReferralOrderReward? _$v;

  String? _amount;
  String? get amount => _$this._amount;
  set amount(String? amount) => _$this._amount = amount;

  String? _currencyCode;
  String? get currencyCode => _$this._currencyCode;
  set currencyCode(String? currencyCode) => _$this._currencyCode = currencyCode;

  DateTime? _expiresAt;
  DateTime? get expiresAt => _$this._expiresAt;
  set expiresAt(DateTime? expiresAt) => _$this._expiresAt = expiresAt;

  int? _points;
  int? get points => _$this._points;
  set points(int? points) => _$this._points = points;

  ReferralOrderRewardStatusEnum? _status;
  ReferralOrderRewardStatusEnum? get status => _$this._status;
  set status(ReferralOrderRewardStatusEnum? status) => _$this._status = status;

  String? _type;
  String? get type => _$this._type;
  set type(String? type) => _$this._type = type;

  ReferralOrderRewardBuilder() {
    ReferralOrderReward._defaults(this);
  }

  ReferralOrderRewardBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _amount = $v.amount;
      _currencyCode = $v.currencyCode;
      _expiresAt = $v.expiresAt;
      _points = $v.points;
      _status = $v.status;
      _type = $v.type;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ReferralOrderReward other) {
    _$v = other as _$ReferralOrderReward;
  }

  @override
  void update(void Function(ReferralOrderRewardBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ReferralOrderReward build() => _build();

  _$ReferralOrderReward _build() {
    final _$result =
        _$v ??
        _$ReferralOrderReward._(
          amount: BuiltValueNullFieldError.checkNotNull(
            amount,
            r'ReferralOrderReward',
            'amount',
          ),
          currencyCode: BuiltValueNullFieldError.checkNotNull(
            currencyCode,
            r'ReferralOrderReward',
            'currencyCode',
          ),
          expiresAt: expiresAt,
          points: points,
          status: BuiltValueNullFieldError.checkNotNull(
            status,
            r'ReferralOrderReward',
            'status',
          ),
          type: BuiltValueNullFieldError.checkNotNull(
            type,
            r'ReferralOrderReward',
            'type',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
