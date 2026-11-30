// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'referral_identity_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ReferralIdentityResponse extends ReferralIdentityResponse {
  @override
  final String code;
  @override
  final DateTime createdAt;
  @override
  final String? currencyCode;
  @override
  final int customerId;
  @override
  final String id;
  @override
  final String linkPath;
  @override
  final String? linkUrl;
  @override
  final int successfulReferralsCount;
  @override
  final String? totalCashbackRewardsIssued;
  @override
  final String? totalLoyaltyRewardsIssued;
  @override
  final String totalRevenueAttributed;
  @override
  final String totalRewardsIssued;

  factory _$ReferralIdentityResponse([
    void Function(ReferralIdentityResponseBuilder)? updates,
  ]) => (ReferralIdentityResponseBuilder()..update(updates))._build();

  _$ReferralIdentityResponse._({
    required this.code,
    required this.createdAt,
    this.currencyCode,
    required this.customerId,
    required this.id,
    required this.linkPath,
    this.linkUrl,
    required this.successfulReferralsCount,
    this.totalCashbackRewardsIssued,
    this.totalLoyaltyRewardsIssued,
    required this.totalRevenueAttributed,
    required this.totalRewardsIssued,
  }) : super._();
  @override
  ReferralIdentityResponse rebuild(
    void Function(ReferralIdentityResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ReferralIdentityResponseBuilder toBuilder() =>
      ReferralIdentityResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ReferralIdentityResponse &&
        code == other.code &&
        createdAt == other.createdAt &&
        currencyCode == other.currencyCode &&
        customerId == other.customerId &&
        id == other.id &&
        linkPath == other.linkPath &&
        linkUrl == other.linkUrl &&
        successfulReferralsCount == other.successfulReferralsCount &&
        totalCashbackRewardsIssued == other.totalCashbackRewardsIssued &&
        totalLoyaltyRewardsIssued == other.totalLoyaltyRewardsIssued &&
        totalRevenueAttributed == other.totalRevenueAttributed &&
        totalRewardsIssued == other.totalRewardsIssued;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, currencyCode.hashCode);
    _$hash = $jc(_$hash, customerId.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, linkPath.hashCode);
    _$hash = $jc(_$hash, linkUrl.hashCode);
    _$hash = $jc(_$hash, successfulReferralsCount.hashCode);
    _$hash = $jc(_$hash, totalCashbackRewardsIssued.hashCode);
    _$hash = $jc(_$hash, totalLoyaltyRewardsIssued.hashCode);
    _$hash = $jc(_$hash, totalRevenueAttributed.hashCode);
    _$hash = $jc(_$hash, totalRewardsIssued.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ReferralIdentityResponse')
          ..add('code', code)
          ..add('createdAt', createdAt)
          ..add('currencyCode', currencyCode)
          ..add('customerId', customerId)
          ..add('id', id)
          ..add('linkPath', linkPath)
          ..add('linkUrl', linkUrl)
          ..add('successfulReferralsCount', successfulReferralsCount)
          ..add('totalCashbackRewardsIssued', totalCashbackRewardsIssued)
          ..add('totalLoyaltyRewardsIssued', totalLoyaltyRewardsIssued)
          ..add('totalRevenueAttributed', totalRevenueAttributed)
          ..add('totalRewardsIssued', totalRewardsIssued))
        .toString();
  }
}

class ReferralIdentityResponseBuilder
    implements
        Builder<ReferralIdentityResponse, ReferralIdentityResponseBuilder> {
  _$ReferralIdentityResponse? _$v;

  String? _code;
  String? get code => _$this._code;
  set code(String? code) => _$this._code = code;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  String? _currencyCode;
  String? get currencyCode => _$this._currencyCode;
  set currencyCode(String? currencyCode) => _$this._currencyCode = currencyCode;

  int? _customerId;
  int? get customerId => _$this._customerId;
  set customerId(int? customerId) => _$this._customerId = customerId;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _linkPath;
  String? get linkPath => _$this._linkPath;
  set linkPath(String? linkPath) => _$this._linkPath = linkPath;

  String? _linkUrl;
  String? get linkUrl => _$this._linkUrl;
  set linkUrl(String? linkUrl) => _$this._linkUrl = linkUrl;

  int? _successfulReferralsCount;
  int? get successfulReferralsCount => _$this._successfulReferralsCount;
  set successfulReferralsCount(int? successfulReferralsCount) =>
      _$this._successfulReferralsCount = successfulReferralsCount;

  String? _totalCashbackRewardsIssued;
  String? get totalCashbackRewardsIssued => _$this._totalCashbackRewardsIssued;
  set totalCashbackRewardsIssued(String? totalCashbackRewardsIssued) =>
      _$this._totalCashbackRewardsIssued = totalCashbackRewardsIssued;

  String? _totalLoyaltyRewardsIssued;
  String? get totalLoyaltyRewardsIssued => _$this._totalLoyaltyRewardsIssued;
  set totalLoyaltyRewardsIssued(String? totalLoyaltyRewardsIssued) =>
      _$this._totalLoyaltyRewardsIssued = totalLoyaltyRewardsIssued;

  String? _totalRevenueAttributed;
  String? get totalRevenueAttributed => _$this._totalRevenueAttributed;
  set totalRevenueAttributed(String? totalRevenueAttributed) =>
      _$this._totalRevenueAttributed = totalRevenueAttributed;

  String? _totalRewardsIssued;
  String? get totalRewardsIssued => _$this._totalRewardsIssued;
  set totalRewardsIssued(String? totalRewardsIssued) =>
      _$this._totalRewardsIssued = totalRewardsIssued;

  ReferralIdentityResponseBuilder() {
    ReferralIdentityResponse._defaults(this);
  }

  ReferralIdentityResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _code = $v.code;
      _createdAt = $v.createdAt;
      _currencyCode = $v.currencyCode;
      _customerId = $v.customerId;
      _id = $v.id;
      _linkPath = $v.linkPath;
      _linkUrl = $v.linkUrl;
      _successfulReferralsCount = $v.successfulReferralsCount;
      _totalCashbackRewardsIssued = $v.totalCashbackRewardsIssued;
      _totalLoyaltyRewardsIssued = $v.totalLoyaltyRewardsIssued;
      _totalRevenueAttributed = $v.totalRevenueAttributed;
      _totalRewardsIssued = $v.totalRewardsIssued;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ReferralIdentityResponse other) {
    _$v = other as _$ReferralIdentityResponse;
  }

  @override
  void update(void Function(ReferralIdentityResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ReferralIdentityResponse build() => _build();

  _$ReferralIdentityResponse _build() {
    final _$result =
        _$v ??
        _$ReferralIdentityResponse._(
          code: BuiltValueNullFieldError.checkNotNull(
            code,
            r'ReferralIdentityResponse',
            'code',
          ),
          createdAt: BuiltValueNullFieldError.checkNotNull(
            createdAt,
            r'ReferralIdentityResponse',
            'createdAt',
          ),
          currencyCode: currencyCode,
          customerId: BuiltValueNullFieldError.checkNotNull(
            customerId,
            r'ReferralIdentityResponse',
            'customerId',
          ),
          id: BuiltValueNullFieldError.checkNotNull(
            id,
            r'ReferralIdentityResponse',
            'id',
          ),
          linkPath: BuiltValueNullFieldError.checkNotNull(
            linkPath,
            r'ReferralIdentityResponse',
            'linkPath',
          ),
          linkUrl: linkUrl,
          successfulReferralsCount: BuiltValueNullFieldError.checkNotNull(
            successfulReferralsCount,
            r'ReferralIdentityResponse',
            'successfulReferralsCount',
          ),
          totalCashbackRewardsIssued: totalCashbackRewardsIssued,
          totalLoyaltyRewardsIssued: totalLoyaltyRewardsIssued,
          totalRevenueAttributed: BuiltValueNullFieldError.checkNotNull(
            totalRevenueAttributed,
            r'ReferralIdentityResponse',
            'totalRevenueAttributed',
          ),
          totalRewardsIssued: BuiltValueNullFieldError.checkNotNull(
            totalRewardsIssued,
            r'ReferralIdentityResponse',
            'totalRewardsIssued',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
