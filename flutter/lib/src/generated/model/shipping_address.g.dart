// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shipping_address.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ShippingAddress extends ShippingAddress {
  @override
  final BuiltMap<String, JsonObject?> city;
  @override
  final BuiltMap<String, JsonObject?> country;
  @override
  final String? district;
  @override
  final String? formattedAddress;
  @override
  final String? shortAddress;
  @override
  final String? street;

  factory _$ShippingAddress([void Function(ShippingAddressBuilder)? updates]) =>
      (ShippingAddressBuilder()..update(updates))._build();

  _$ShippingAddress._({
    required this.city,
    required this.country,
    this.district,
    this.formattedAddress,
    this.shortAddress,
    this.street,
  }) : super._();
  @override
  ShippingAddress rebuild(void Function(ShippingAddressBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ShippingAddressBuilder toBuilder() => ShippingAddressBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ShippingAddress &&
        city == other.city &&
        country == other.country &&
        district == other.district &&
        formattedAddress == other.formattedAddress &&
        shortAddress == other.shortAddress &&
        street == other.street;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, city.hashCode);
    _$hash = $jc(_$hash, country.hashCode);
    _$hash = $jc(_$hash, district.hashCode);
    _$hash = $jc(_$hash, formattedAddress.hashCode);
    _$hash = $jc(_$hash, shortAddress.hashCode);
    _$hash = $jc(_$hash, street.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ShippingAddress')
          ..add('city', city)
          ..add('country', country)
          ..add('district', district)
          ..add('formattedAddress', formattedAddress)
          ..add('shortAddress', shortAddress)
          ..add('street', street))
        .toString();
  }
}

class ShippingAddressBuilder
    implements Builder<ShippingAddress, ShippingAddressBuilder> {
  _$ShippingAddress? _$v;

  MapBuilder<String, JsonObject?>? _city;
  MapBuilder<String, JsonObject?> get city =>
      _$this._city ??= MapBuilder<String, JsonObject?>();
  set city(MapBuilder<String, JsonObject?>? city) => _$this._city = city;

  MapBuilder<String, JsonObject?>? _country;
  MapBuilder<String, JsonObject?> get country =>
      _$this._country ??= MapBuilder<String, JsonObject?>();
  set country(MapBuilder<String, JsonObject?>? country) =>
      _$this._country = country;

  String? _district;
  String? get district => _$this._district;
  set district(String? district) => _$this._district = district;

  String? _formattedAddress;
  String? get formattedAddress => _$this._formattedAddress;
  set formattedAddress(String? formattedAddress) =>
      _$this._formattedAddress = formattedAddress;

  String? _shortAddress;
  String? get shortAddress => _$this._shortAddress;
  set shortAddress(String? shortAddress) => _$this._shortAddress = shortAddress;

  String? _street;
  String? get street => _$this._street;
  set street(String? street) => _$this._street = street;

  ShippingAddressBuilder() {
    ShippingAddress._defaults(this);
  }

  ShippingAddressBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _city = $v.city.toBuilder();
      _country = $v.country.toBuilder();
      _district = $v.district;
      _formattedAddress = $v.formattedAddress;
      _shortAddress = $v.shortAddress;
      _street = $v.street;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ShippingAddress other) {
    _$v = other as _$ShippingAddress;
  }

  @override
  void update(void Function(ShippingAddressBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ShippingAddress build() => _build();

  _$ShippingAddress _build() {
    _$ShippingAddress _$result;
    try {
      _$result =
          _$v ??
          _$ShippingAddress._(
            city: city.build(),
            country: country.build(),
            district: district,
            formattedAddress: formattedAddress,
            shortAddress: shortAddress,
            street: street,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'city';
        city.build();
        _$failedField = 'country';
        country.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ShippingAddress',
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
