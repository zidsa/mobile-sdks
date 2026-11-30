// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_b2_b_profile_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$UpdateB2BProfileRequest extends UpdateB2BProfileRequest {
  @override
  final String? businessName;
  @override
  final String? commercialRegistration;
  @override
  final String? taxNumber;
  @override
  final String type;

  factory _$UpdateB2BProfileRequest([
    void Function(UpdateB2BProfileRequestBuilder)? updates,
  ]) => (UpdateB2BProfileRequestBuilder()..update(updates))._build();

  _$UpdateB2BProfileRequest._({
    this.businessName,
    this.commercialRegistration,
    this.taxNumber,
    required this.type,
  }) : super._();
  @override
  UpdateB2BProfileRequest rebuild(
    void Function(UpdateB2BProfileRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  UpdateB2BProfileRequestBuilder toBuilder() =>
      UpdateB2BProfileRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UpdateB2BProfileRequest &&
        businessName == other.businessName &&
        commercialRegistration == other.commercialRegistration &&
        taxNumber == other.taxNumber &&
        type == other.type;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, businessName.hashCode);
    _$hash = $jc(_$hash, commercialRegistration.hashCode);
    _$hash = $jc(_$hash, taxNumber.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'UpdateB2BProfileRequest')
          ..add('businessName', businessName)
          ..add('commercialRegistration', commercialRegistration)
          ..add('taxNumber', taxNumber)
          ..add('type', type))
        .toString();
  }
}

class UpdateB2BProfileRequestBuilder
    implements
        Builder<UpdateB2BProfileRequest, UpdateB2BProfileRequestBuilder> {
  _$UpdateB2BProfileRequest? _$v;

  String? _businessName;
  String? get businessName => _$this._businessName;
  set businessName(String? businessName) => _$this._businessName = businessName;

  String? _commercialRegistration;
  String? get commercialRegistration => _$this._commercialRegistration;
  set commercialRegistration(String? commercialRegistration) =>
      _$this._commercialRegistration = commercialRegistration;

  String? _taxNumber;
  String? get taxNumber => _$this._taxNumber;
  set taxNumber(String? taxNumber) => _$this._taxNumber = taxNumber;

  String? _type;
  String? get type => _$this._type;
  set type(String? type) => _$this._type = type;

  UpdateB2BProfileRequestBuilder() {
    UpdateB2BProfileRequest._defaults(this);
  }

  UpdateB2BProfileRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _businessName = $v.businessName;
      _commercialRegistration = $v.commercialRegistration;
      _taxNumber = $v.taxNumber;
      _type = $v.type;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UpdateB2BProfileRequest other) {
    _$v = other as _$UpdateB2BProfileRequest;
  }

  @override
  void update(void Function(UpdateB2BProfileRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UpdateB2BProfileRequest build() => _build();

  _$UpdateB2BProfileRequest _build() {
    final _$result =
        _$v ??
        _$UpdateB2BProfileRequest._(
          businessName: businessName,
          commercialRegistration: commercialRegistration,
          taxNumber: taxNumber,
          type: BuiltValueNullFieldError.checkNotNull(
            type,
            r'UpdateB2BProfileRequest',
            'type',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
