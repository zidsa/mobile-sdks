// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'business_address.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BusinessAddress extends BusinessAddress {
  @override
  final String? additionalPostalCode;
  @override
  final String? buildingNo;
  @override
  final StorefrontModelsCity? city;
  @override
  final String? district;
  @override
  final String? latitude;
  @override
  final String? longitude;
  @override
  final String? nationalAddressCertificate;
  @override
  final String? postalCode;
  @override
  final bool? showLocation;
  @override
  final String? street;

  factory _$BusinessAddress([void Function(BusinessAddressBuilder)? updates]) =>
      (BusinessAddressBuilder()..update(updates))._build();

  _$BusinessAddress._({
    this.additionalPostalCode,
    this.buildingNo,
    this.city,
    this.district,
    this.latitude,
    this.longitude,
    this.nationalAddressCertificate,
    this.postalCode,
    this.showLocation,
    this.street,
  }) : super._();
  @override
  BusinessAddress rebuild(void Function(BusinessAddressBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BusinessAddressBuilder toBuilder() => BusinessAddressBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BusinessAddress &&
        additionalPostalCode == other.additionalPostalCode &&
        buildingNo == other.buildingNo &&
        city == other.city &&
        district == other.district &&
        latitude == other.latitude &&
        longitude == other.longitude &&
        nationalAddressCertificate == other.nationalAddressCertificate &&
        postalCode == other.postalCode &&
        showLocation == other.showLocation &&
        street == other.street;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, additionalPostalCode.hashCode);
    _$hash = $jc(_$hash, buildingNo.hashCode);
    _$hash = $jc(_$hash, city.hashCode);
    _$hash = $jc(_$hash, district.hashCode);
    _$hash = $jc(_$hash, latitude.hashCode);
    _$hash = $jc(_$hash, longitude.hashCode);
    _$hash = $jc(_$hash, nationalAddressCertificate.hashCode);
    _$hash = $jc(_$hash, postalCode.hashCode);
    _$hash = $jc(_$hash, showLocation.hashCode);
    _$hash = $jc(_$hash, street.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BusinessAddress')
          ..add('additionalPostalCode', additionalPostalCode)
          ..add('buildingNo', buildingNo)
          ..add('city', city)
          ..add('district', district)
          ..add('latitude', latitude)
          ..add('longitude', longitude)
          ..add('nationalAddressCertificate', nationalAddressCertificate)
          ..add('postalCode', postalCode)
          ..add('showLocation', showLocation)
          ..add('street', street))
        .toString();
  }
}

class BusinessAddressBuilder
    implements Builder<BusinessAddress, BusinessAddressBuilder> {
  _$BusinessAddress? _$v;

  String? _additionalPostalCode;
  String? get additionalPostalCode => _$this._additionalPostalCode;
  set additionalPostalCode(String? additionalPostalCode) =>
      _$this._additionalPostalCode = additionalPostalCode;

  String? _buildingNo;
  String? get buildingNo => _$this._buildingNo;
  set buildingNo(String? buildingNo) => _$this._buildingNo = buildingNo;

  StorefrontModelsCityBuilder? _city;
  StorefrontModelsCityBuilder get city =>
      _$this._city ??= StorefrontModelsCityBuilder();
  set city(StorefrontModelsCityBuilder? city) => _$this._city = city;

  String? _district;
  String? get district => _$this._district;
  set district(String? district) => _$this._district = district;

  String? _latitude;
  String? get latitude => _$this._latitude;
  set latitude(String? latitude) => _$this._latitude = latitude;

  String? _longitude;
  String? get longitude => _$this._longitude;
  set longitude(String? longitude) => _$this._longitude = longitude;

  String? _nationalAddressCertificate;
  String? get nationalAddressCertificate => _$this._nationalAddressCertificate;
  set nationalAddressCertificate(String? nationalAddressCertificate) =>
      _$this._nationalAddressCertificate = nationalAddressCertificate;

  String? _postalCode;
  String? get postalCode => _$this._postalCode;
  set postalCode(String? postalCode) => _$this._postalCode = postalCode;

  bool? _showLocation;
  bool? get showLocation => _$this._showLocation;
  set showLocation(bool? showLocation) => _$this._showLocation = showLocation;

  String? _street;
  String? get street => _$this._street;
  set street(String? street) => _$this._street = street;

  BusinessAddressBuilder() {
    BusinessAddress._defaults(this);
  }

  BusinessAddressBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _additionalPostalCode = $v.additionalPostalCode;
      _buildingNo = $v.buildingNo;
      _city = $v.city?.toBuilder();
      _district = $v.district;
      _latitude = $v.latitude;
      _longitude = $v.longitude;
      _nationalAddressCertificate = $v.nationalAddressCertificate;
      _postalCode = $v.postalCode;
      _showLocation = $v.showLocation;
      _street = $v.street;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BusinessAddress other) {
    _$v = other as _$BusinessAddress;
  }

  @override
  void update(void Function(BusinessAddressBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BusinessAddress build() => _build();

  _$BusinessAddress _build() {
    _$BusinessAddress _$result;
    try {
      _$result =
          _$v ??
          _$BusinessAddress._(
            additionalPostalCode: additionalPostalCode,
            buildingNo: buildingNo,
            city: _city?.build(),
            district: district,
            latitude: latitude,
            longitude: longitude,
            nationalAddressCertificate: nationalAddressCertificate,
            postalCode: postalCode,
            showLocation: showLocation,
            street: street,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'city';
        _city?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'BusinessAddress',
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
