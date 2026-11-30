// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'complete_recipient_address_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CompleteRecipientAddressRequest
    extends CompleteRecipientAddressRequest {
  @override
  final String? additionalNumber;
  @override
  final String? buildingNumber;
  @override
  final String district;
  @override
  final String? formattedAddress;
  @override
  final num? lat;
  @override
  final num? lng;
  @override
  final String? postcode;
  @override
  final String? shortAddress;
  @override
  final String street;

  factory _$CompleteRecipientAddressRequest([
    void Function(CompleteRecipientAddressRequestBuilder)? updates,
  ]) => (CompleteRecipientAddressRequestBuilder()..update(updates))._build();

  _$CompleteRecipientAddressRequest._({
    this.additionalNumber,
    this.buildingNumber,
    required this.district,
    this.formattedAddress,
    this.lat,
    this.lng,
    this.postcode,
    this.shortAddress,
    required this.street,
  }) : super._();
  @override
  CompleteRecipientAddressRequest rebuild(
    void Function(CompleteRecipientAddressRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  CompleteRecipientAddressRequestBuilder toBuilder() =>
      CompleteRecipientAddressRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CompleteRecipientAddressRequest &&
        additionalNumber == other.additionalNumber &&
        buildingNumber == other.buildingNumber &&
        district == other.district &&
        formattedAddress == other.formattedAddress &&
        lat == other.lat &&
        lng == other.lng &&
        postcode == other.postcode &&
        shortAddress == other.shortAddress &&
        street == other.street;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, additionalNumber.hashCode);
    _$hash = $jc(_$hash, buildingNumber.hashCode);
    _$hash = $jc(_$hash, district.hashCode);
    _$hash = $jc(_$hash, formattedAddress.hashCode);
    _$hash = $jc(_$hash, lat.hashCode);
    _$hash = $jc(_$hash, lng.hashCode);
    _$hash = $jc(_$hash, postcode.hashCode);
    _$hash = $jc(_$hash, shortAddress.hashCode);
    _$hash = $jc(_$hash, street.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CompleteRecipientAddressRequest')
          ..add('additionalNumber', additionalNumber)
          ..add('buildingNumber', buildingNumber)
          ..add('district', district)
          ..add('formattedAddress', formattedAddress)
          ..add('lat', lat)
          ..add('lng', lng)
          ..add('postcode', postcode)
          ..add('shortAddress', shortAddress)
          ..add('street', street))
        .toString();
  }
}

class CompleteRecipientAddressRequestBuilder
    implements
        Builder<
          CompleteRecipientAddressRequest,
          CompleteRecipientAddressRequestBuilder
        > {
  _$CompleteRecipientAddressRequest? _$v;

  String? _additionalNumber;
  String? get additionalNumber => _$this._additionalNumber;
  set additionalNumber(String? additionalNumber) =>
      _$this._additionalNumber = additionalNumber;

  String? _buildingNumber;
  String? get buildingNumber => _$this._buildingNumber;
  set buildingNumber(String? buildingNumber) =>
      _$this._buildingNumber = buildingNumber;

  String? _district;
  String? get district => _$this._district;
  set district(String? district) => _$this._district = district;

  String? _formattedAddress;
  String? get formattedAddress => _$this._formattedAddress;
  set formattedAddress(String? formattedAddress) =>
      _$this._formattedAddress = formattedAddress;

  num? _lat;
  num? get lat => _$this._lat;
  set lat(num? lat) => _$this._lat = lat;

  num? _lng;
  num? get lng => _$this._lng;
  set lng(num? lng) => _$this._lng = lng;

  String? _postcode;
  String? get postcode => _$this._postcode;
  set postcode(String? postcode) => _$this._postcode = postcode;

  String? _shortAddress;
  String? get shortAddress => _$this._shortAddress;
  set shortAddress(String? shortAddress) => _$this._shortAddress = shortAddress;

  String? _street;
  String? get street => _$this._street;
  set street(String? street) => _$this._street = street;

  CompleteRecipientAddressRequestBuilder() {
    CompleteRecipientAddressRequest._defaults(this);
  }

  CompleteRecipientAddressRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _additionalNumber = $v.additionalNumber;
      _buildingNumber = $v.buildingNumber;
      _district = $v.district;
      _formattedAddress = $v.formattedAddress;
      _lat = $v.lat;
      _lng = $v.lng;
      _postcode = $v.postcode;
      _shortAddress = $v.shortAddress;
      _street = $v.street;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CompleteRecipientAddressRequest other) {
    _$v = other as _$CompleteRecipientAddressRequest;
  }

  @override
  void update(void Function(CompleteRecipientAddressRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CompleteRecipientAddressRequest build() => _build();

  _$CompleteRecipientAddressRequest _build() {
    final _$result =
        _$v ??
        _$CompleteRecipientAddressRequest._(
          additionalNumber: additionalNumber,
          buildingNumber: buildingNumber,
          district: BuiltValueNullFieldError.checkNotNull(
            district,
            r'CompleteRecipientAddressRequest',
            'district',
          ),
          formattedAddress: formattedAddress,
          lat: lat,
          lng: lng,
          postcode: postcode,
          shortAddress: shortAddress,
          street: BuiltValueNullFieldError.checkNotNull(
            street,
            r'CompleteRecipientAddressRequest',
            'street',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
