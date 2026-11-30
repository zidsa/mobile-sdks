// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'locations_models_shipping_method.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$LocationsModelsShippingMethod extends LocationsModelsShippingMethod {
  @override
  final String? description;
  @override
  final int? id;
  @override
  final String? name;

  factory _$LocationsModelsShippingMethod([
    void Function(LocationsModelsShippingMethodBuilder)? updates,
  ]) => (LocationsModelsShippingMethodBuilder()..update(updates))._build();

  _$LocationsModelsShippingMethod._({this.description, this.id, this.name})
    : super._();
  @override
  LocationsModelsShippingMethod rebuild(
    void Function(LocationsModelsShippingMethodBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  LocationsModelsShippingMethodBuilder toBuilder() =>
      LocationsModelsShippingMethodBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is LocationsModelsShippingMethod &&
        description == other.description &&
        id == other.id &&
        name == other.name;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'LocationsModelsShippingMethod')
          ..add('description', description)
          ..add('id', id)
          ..add('name', name))
        .toString();
  }
}

class LocationsModelsShippingMethodBuilder
    implements
        Builder<
          LocationsModelsShippingMethod,
          LocationsModelsShippingMethodBuilder
        > {
  _$LocationsModelsShippingMethod? _$v;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  LocationsModelsShippingMethodBuilder() {
    LocationsModelsShippingMethod._defaults(this);
  }

  LocationsModelsShippingMethodBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _description = $v.description;
      _id = $v.id;
      _name = $v.name;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(LocationsModelsShippingMethod other) {
    _$v = other as _$LocationsModelsShippingMethod;
  }

  @override
  void update(void Function(LocationsModelsShippingMethodBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  LocationsModelsShippingMethod build() => _build();

  _$LocationsModelsShippingMethod _build() {
    final _$result =
        _$v ??
        _$LocationsModelsShippingMethod._(
          description: description,
          id: id,
          name: name,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
