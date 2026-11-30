// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fulfillment_inventory.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$FulfillmentInventory extends FulfillmentInventory {
  @override
  final StorefrontModelsCity? city;
  @override
  final Point? coordinates;
  @override
  final num? distanceM;
  @override
  final String? district;
  @override
  final String? fullAddress;
  @override
  final String id;
  @override
  final String? name;
  @override
  final LocationsModelsShippingMethod? shippingMethod;
  @override
  final String? shortAddress;
  @override
  final String? street;

  factory _$FulfillmentInventory([
    void Function(FulfillmentInventoryBuilder)? updates,
  ]) => (FulfillmentInventoryBuilder()..update(updates))._build();

  _$FulfillmentInventory._({
    this.city,
    this.coordinates,
    this.distanceM,
    this.district,
    this.fullAddress,
    required this.id,
    this.name,
    this.shippingMethod,
    this.shortAddress,
    this.street,
  }) : super._();
  @override
  FulfillmentInventory rebuild(
    void Function(FulfillmentInventoryBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  FulfillmentInventoryBuilder toBuilder() =>
      FulfillmentInventoryBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is FulfillmentInventory &&
        city == other.city &&
        coordinates == other.coordinates &&
        distanceM == other.distanceM &&
        district == other.district &&
        fullAddress == other.fullAddress &&
        id == other.id &&
        name == other.name &&
        shippingMethod == other.shippingMethod &&
        shortAddress == other.shortAddress &&
        street == other.street;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, city.hashCode);
    _$hash = $jc(_$hash, coordinates.hashCode);
    _$hash = $jc(_$hash, distanceM.hashCode);
    _$hash = $jc(_$hash, district.hashCode);
    _$hash = $jc(_$hash, fullAddress.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, shippingMethod.hashCode);
    _$hash = $jc(_$hash, shortAddress.hashCode);
    _$hash = $jc(_$hash, street.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'FulfillmentInventory')
          ..add('city', city)
          ..add('coordinates', coordinates)
          ..add('distanceM', distanceM)
          ..add('district', district)
          ..add('fullAddress', fullAddress)
          ..add('id', id)
          ..add('name', name)
          ..add('shippingMethod', shippingMethod)
          ..add('shortAddress', shortAddress)
          ..add('street', street))
        .toString();
  }
}

class FulfillmentInventoryBuilder
    implements Builder<FulfillmentInventory, FulfillmentInventoryBuilder> {
  _$FulfillmentInventory? _$v;

  StorefrontModelsCityBuilder? _city;
  StorefrontModelsCityBuilder get city =>
      _$this._city ??= StorefrontModelsCityBuilder();
  set city(StorefrontModelsCityBuilder? city) => _$this._city = city;

  PointBuilder? _coordinates;
  PointBuilder get coordinates => _$this._coordinates ??= PointBuilder();
  set coordinates(PointBuilder? coordinates) =>
      _$this._coordinates = coordinates;

  num? _distanceM;
  num? get distanceM => _$this._distanceM;
  set distanceM(num? distanceM) => _$this._distanceM = distanceM;

  String? _district;
  String? get district => _$this._district;
  set district(String? district) => _$this._district = district;

  String? _fullAddress;
  String? get fullAddress => _$this._fullAddress;
  set fullAddress(String? fullAddress) => _$this._fullAddress = fullAddress;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  LocationsModelsShippingMethodBuilder? _shippingMethod;
  LocationsModelsShippingMethodBuilder get shippingMethod =>
      _$this._shippingMethod ??= LocationsModelsShippingMethodBuilder();
  set shippingMethod(LocationsModelsShippingMethodBuilder? shippingMethod) =>
      _$this._shippingMethod = shippingMethod;

  String? _shortAddress;
  String? get shortAddress => _$this._shortAddress;
  set shortAddress(String? shortAddress) => _$this._shortAddress = shortAddress;

  String? _street;
  String? get street => _$this._street;
  set street(String? street) => _$this._street = street;

  FulfillmentInventoryBuilder() {
    FulfillmentInventory._defaults(this);
  }

  FulfillmentInventoryBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _city = $v.city?.toBuilder();
      _coordinates = $v.coordinates?.toBuilder();
      _distanceM = $v.distanceM;
      _district = $v.district;
      _fullAddress = $v.fullAddress;
      _id = $v.id;
      _name = $v.name;
      _shippingMethod = $v.shippingMethod?.toBuilder();
      _shortAddress = $v.shortAddress;
      _street = $v.street;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(FulfillmentInventory other) {
    _$v = other as _$FulfillmentInventory;
  }

  @override
  void update(void Function(FulfillmentInventoryBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  FulfillmentInventory build() => _build();

  _$FulfillmentInventory _build() {
    _$FulfillmentInventory _$result;
    try {
      _$result =
          _$v ??
          _$FulfillmentInventory._(
            city: _city?.build(),
            coordinates: _coordinates?.build(),
            distanceM: distanceM,
            district: district,
            fullAddress: fullAddress,
            id: BuiltValueNullFieldError.checkNotNull(
              id,
              r'FulfillmentInventory',
              'id',
            ),
            name: name,
            shippingMethod: _shippingMethod?.build(),
            shortAddress: shortAddress,
            street: street,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'city';
        _city?.build();
        _$failedField = 'coordinates';
        _coordinates?.build();

        _$failedField = 'shippingMethod';
        _shippingMethod?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'FulfillmentInventory',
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
