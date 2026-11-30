// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'checkout_models_city.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CheckoutModelsCity extends CheckoutModelsCity {
  @override
  final String? arName;
  @override
  final String? enName;
  @override
  final int id;
  @override
  final String? name;

  factory _$CheckoutModelsCity([
    void Function(CheckoutModelsCityBuilder)? updates,
  ]) => (CheckoutModelsCityBuilder()..update(updates))._build();

  _$CheckoutModelsCity._({
    this.arName,
    this.enName,
    required this.id,
    this.name,
  }) : super._();
  @override
  CheckoutModelsCity rebuild(
    void Function(CheckoutModelsCityBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  CheckoutModelsCityBuilder toBuilder() =>
      CheckoutModelsCityBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CheckoutModelsCity &&
        arName == other.arName &&
        enName == other.enName &&
        id == other.id &&
        name == other.name;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, arName.hashCode);
    _$hash = $jc(_$hash, enName.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CheckoutModelsCity')
          ..add('arName', arName)
          ..add('enName', enName)
          ..add('id', id)
          ..add('name', name))
        .toString();
  }
}

class CheckoutModelsCityBuilder
    implements Builder<CheckoutModelsCity, CheckoutModelsCityBuilder> {
  _$CheckoutModelsCity? _$v;

  String? _arName;
  String? get arName => _$this._arName;
  set arName(String? arName) => _$this._arName = arName;

  String? _enName;
  String? get enName => _$this._enName;
  set enName(String? enName) => _$this._enName = enName;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  CheckoutModelsCityBuilder() {
    CheckoutModelsCity._defaults(this);
  }

  CheckoutModelsCityBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _arName = $v.arName;
      _enName = $v.enName;
      _id = $v.id;
      _name = $v.name;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CheckoutModelsCity other) {
    _$v = other as _$CheckoutModelsCity;
  }

  @override
  void update(void Function(CheckoutModelsCityBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CheckoutModelsCity build() => _build();

  _$CheckoutModelsCity _build() {
    final _$result =
        _$v ??
        _$CheckoutModelsCity._(
          arName: arName,
          enName: enName,
          id: BuiltValueNullFieldError.checkNotNull(
            id,
            r'CheckoutModelsCity',
            'id',
          ),
          name: name,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
