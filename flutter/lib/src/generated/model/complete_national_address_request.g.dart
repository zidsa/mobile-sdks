// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'complete_national_address_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CompleteNationalAddressRequest extends CompleteNationalAddressRequest {
  @override
  final num? lat;
  @override
  final num? lng;
  @override
  final String? shortAddress;

  factory _$CompleteNationalAddressRequest([
    void Function(CompleteNationalAddressRequestBuilder)? updates,
  ]) => (CompleteNationalAddressRequestBuilder()..update(updates))._build();

  _$CompleteNationalAddressRequest._({this.lat, this.lng, this.shortAddress})
    : super._();
  @override
  CompleteNationalAddressRequest rebuild(
    void Function(CompleteNationalAddressRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  CompleteNationalAddressRequestBuilder toBuilder() =>
      CompleteNationalAddressRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CompleteNationalAddressRequest &&
        lat == other.lat &&
        lng == other.lng &&
        shortAddress == other.shortAddress;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, lat.hashCode);
    _$hash = $jc(_$hash, lng.hashCode);
    _$hash = $jc(_$hash, shortAddress.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CompleteNationalAddressRequest')
          ..add('lat', lat)
          ..add('lng', lng)
          ..add('shortAddress', shortAddress))
        .toString();
  }
}

class CompleteNationalAddressRequestBuilder
    implements
        Builder<
          CompleteNationalAddressRequest,
          CompleteNationalAddressRequestBuilder
        > {
  _$CompleteNationalAddressRequest? _$v;

  num? _lat;
  num? get lat => _$this._lat;
  set lat(num? lat) => _$this._lat = lat;

  num? _lng;
  num? get lng => _$this._lng;
  set lng(num? lng) => _$this._lng = lng;

  String? _shortAddress;
  String? get shortAddress => _$this._shortAddress;
  set shortAddress(String? shortAddress) => _$this._shortAddress = shortAddress;

  CompleteNationalAddressRequestBuilder() {
    CompleteNationalAddressRequest._defaults(this);
  }

  CompleteNationalAddressRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _lat = $v.lat;
      _lng = $v.lng;
      _shortAddress = $v.shortAddress;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CompleteNationalAddressRequest other) {
    _$v = other as _$CompleteNationalAddressRequest;
  }

  @override
  void update(void Function(CompleteNationalAddressRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CompleteNationalAddressRequest build() => _build();

  _$CompleteNationalAddressRequest _build() {
    final _$result =
        _$v ??
        _$CompleteNationalAddressRequest._(
          lat: lat,
          lng: lng,
          shortAddress: shortAddress,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
