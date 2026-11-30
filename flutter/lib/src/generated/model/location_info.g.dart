// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_info.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$LocationInfo extends LocationInfo {
  @override
  final String? fullAddress;
  @override
  final String id;
  @override
  final String name;
  @override
  final String type;

  factory _$LocationInfo([void Function(LocationInfoBuilder)? updates]) =>
      (LocationInfoBuilder()..update(updates))._build();

  _$LocationInfo._({
    this.fullAddress,
    required this.id,
    required this.name,
    required this.type,
  }) : super._();
  @override
  LocationInfo rebuild(void Function(LocationInfoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  LocationInfoBuilder toBuilder() => LocationInfoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is LocationInfo &&
        fullAddress == other.fullAddress &&
        id == other.id &&
        name == other.name &&
        type == other.type;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, fullAddress.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'LocationInfo')
          ..add('fullAddress', fullAddress)
          ..add('id', id)
          ..add('name', name)
          ..add('type', type))
        .toString();
  }
}

class LocationInfoBuilder
    implements Builder<LocationInfo, LocationInfoBuilder> {
  _$LocationInfo? _$v;

  String? _fullAddress;
  String? get fullAddress => _$this._fullAddress;
  set fullAddress(String? fullAddress) => _$this._fullAddress = fullAddress;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _type;
  String? get type => _$this._type;
  set type(String? type) => _$this._type = type;

  LocationInfoBuilder() {
    LocationInfo._defaults(this);
  }

  LocationInfoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _fullAddress = $v.fullAddress;
      _id = $v.id;
      _name = $v.name;
      _type = $v.type;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(LocationInfo other) {
    _$v = other as _$LocationInfo;
  }

  @override
  void update(void Function(LocationInfoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  LocationInfo build() => _build();

  _$LocationInfo _build() {
    final _$result =
        _$v ??
        _$LocationInfo._(
          fullAddress: fullAddress,
          id: BuiltValueNullFieldError.checkNotNull(id, r'LocationInfo', 'id'),
          name: BuiltValueNullFieldError.checkNotNull(
            name,
            r'LocationInfo',
            'name',
          ),
          type: BuiltValueNullFieldError.checkNotNull(
            type,
            r'LocationInfo',
            'type',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
