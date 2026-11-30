// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_selection_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$LocationSelectionRequest extends LocationSelectionRequest {
  @override
  final int cityId;
  @override
  final num? latitude;
  @override
  final num? longitude;

  factory _$LocationSelectionRequest([
    void Function(LocationSelectionRequestBuilder)? updates,
  ]) => (LocationSelectionRequestBuilder()..update(updates))._build();

  _$LocationSelectionRequest._({
    required this.cityId,
    this.latitude,
    this.longitude,
  }) : super._();
  @override
  LocationSelectionRequest rebuild(
    void Function(LocationSelectionRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  LocationSelectionRequestBuilder toBuilder() =>
      LocationSelectionRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is LocationSelectionRequest &&
        cityId == other.cityId &&
        latitude == other.latitude &&
        longitude == other.longitude;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, cityId.hashCode);
    _$hash = $jc(_$hash, latitude.hashCode);
    _$hash = $jc(_$hash, longitude.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'LocationSelectionRequest')
          ..add('cityId', cityId)
          ..add('latitude', latitude)
          ..add('longitude', longitude))
        .toString();
  }
}

class LocationSelectionRequestBuilder
    implements
        Builder<LocationSelectionRequest, LocationSelectionRequestBuilder> {
  _$LocationSelectionRequest? _$v;

  int? _cityId;
  int? get cityId => _$this._cityId;
  set cityId(int? cityId) => _$this._cityId = cityId;

  num? _latitude;
  num? get latitude => _$this._latitude;
  set latitude(num? latitude) => _$this._latitude = latitude;

  num? _longitude;
  num? get longitude => _$this._longitude;
  set longitude(num? longitude) => _$this._longitude = longitude;

  LocationSelectionRequestBuilder() {
    LocationSelectionRequest._defaults(this);
  }

  LocationSelectionRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _cityId = $v.cityId;
      _latitude = $v.latitude;
      _longitude = $v.longitude;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(LocationSelectionRequest other) {
    _$v = other as _$LocationSelectionRequest;
  }

  @override
  void update(void Function(LocationSelectionRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  LocationSelectionRequest build() => _build();

  _$LocationSelectionRequest _build() {
    final _$result =
        _$v ??
        _$LocationSelectionRequest._(
          cityId: BuiltValueNullFieldError.checkNotNull(
            cityId,
            r'LocationSelectionRequest',
            'cityId',
          ),
          latitude: latitude,
          longitude: longitude,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
