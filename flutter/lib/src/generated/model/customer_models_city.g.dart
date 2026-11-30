// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_models_city.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CustomerModelsCity extends CustomerModelsCity {
  @override
  final String arName;
  @override
  final String enName;
  @override
  final int id;

  factory _$CustomerModelsCity([
    void Function(CustomerModelsCityBuilder)? updates,
  ]) => (CustomerModelsCityBuilder()..update(updates))._build();

  _$CustomerModelsCity._({
    required this.arName,
    required this.enName,
    required this.id,
  }) : super._();
  @override
  CustomerModelsCity rebuild(
    void Function(CustomerModelsCityBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  CustomerModelsCityBuilder toBuilder() =>
      CustomerModelsCityBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CustomerModelsCity &&
        arName == other.arName &&
        enName == other.enName &&
        id == other.id;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, arName.hashCode);
    _$hash = $jc(_$hash, enName.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CustomerModelsCity')
          ..add('arName', arName)
          ..add('enName', enName)
          ..add('id', id))
        .toString();
  }
}

class CustomerModelsCityBuilder
    implements Builder<CustomerModelsCity, CustomerModelsCityBuilder> {
  _$CustomerModelsCity? _$v;

  String? _arName;
  String? get arName => _$this._arName;
  set arName(String? arName) => _$this._arName = arName;

  String? _enName;
  String? get enName => _$this._enName;
  set enName(String? enName) => _$this._enName = enName;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  CustomerModelsCityBuilder() {
    CustomerModelsCity._defaults(this);
  }

  CustomerModelsCityBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _arName = $v.arName;
      _enName = $v.enName;
      _id = $v.id;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CustomerModelsCity other) {
    _$v = other as _$CustomerModelsCity;
  }

  @override
  void update(void Function(CustomerModelsCityBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CustomerModelsCity build() => _build();

  _$CustomerModelsCity _build() {
    final _$result =
        _$v ??
        _$CustomerModelsCity._(
          arName: BuiltValueNullFieldError.checkNotNull(
            arName,
            r'CustomerModelsCity',
            'arName',
          ),
          enName: BuiltValueNullFieldError.checkNotNull(
            enName,
            r'CustomerModelsCity',
            'enName',
          ),
          id: BuiltValueNullFieldError.checkNotNull(
            id,
            r'CustomerModelsCity',
            'id',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
