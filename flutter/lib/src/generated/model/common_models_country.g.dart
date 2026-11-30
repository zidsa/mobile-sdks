// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'common_models_country.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CommonModelsCountry extends CommonModelsCountry {
  @override
  final String? code;
  @override
  final String? countryCode;
  @override
  final String? currencyCode;
  @override
  final String? flag;
  @override
  final int? id;
  @override
  final String? isoCode2;
  @override
  final String? isoCode3;
  @override
  final String? name;

  factory _$CommonModelsCountry([
    void Function(CommonModelsCountryBuilder)? updates,
  ]) => (CommonModelsCountryBuilder()..update(updates))._build();

  _$CommonModelsCountry._({
    this.code,
    this.countryCode,
    this.currencyCode,
    this.flag,
    this.id,
    this.isoCode2,
    this.isoCode3,
    this.name,
  }) : super._();
  @override
  CommonModelsCountry rebuild(
    void Function(CommonModelsCountryBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  CommonModelsCountryBuilder toBuilder() =>
      CommonModelsCountryBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CommonModelsCountry &&
        code == other.code &&
        countryCode == other.countryCode &&
        currencyCode == other.currencyCode &&
        flag == other.flag &&
        id == other.id &&
        isoCode2 == other.isoCode2 &&
        isoCode3 == other.isoCode3 &&
        name == other.name;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, countryCode.hashCode);
    _$hash = $jc(_$hash, currencyCode.hashCode);
    _$hash = $jc(_$hash, flag.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, isoCode2.hashCode);
    _$hash = $jc(_$hash, isoCode3.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CommonModelsCountry')
          ..add('code', code)
          ..add('countryCode', countryCode)
          ..add('currencyCode', currencyCode)
          ..add('flag', flag)
          ..add('id', id)
          ..add('isoCode2', isoCode2)
          ..add('isoCode3', isoCode3)
          ..add('name', name))
        .toString();
  }
}

class CommonModelsCountryBuilder
    implements Builder<CommonModelsCountry, CommonModelsCountryBuilder> {
  _$CommonModelsCountry? _$v;

  String? _code;
  String? get code => _$this._code;
  set code(String? code) => _$this._code = code;

  String? _countryCode;
  String? get countryCode => _$this._countryCode;
  set countryCode(String? countryCode) => _$this._countryCode = countryCode;

  String? _currencyCode;
  String? get currencyCode => _$this._currencyCode;
  set currencyCode(String? currencyCode) => _$this._currencyCode = currencyCode;

  String? _flag;
  String? get flag => _$this._flag;
  set flag(String? flag) => _$this._flag = flag;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _isoCode2;
  String? get isoCode2 => _$this._isoCode2;
  set isoCode2(String? isoCode2) => _$this._isoCode2 = isoCode2;

  String? _isoCode3;
  String? get isoCode3 => _$this._isoCode3;
  set isoCode3(String? isoCode3) => _$this._isoCode3 = isoCode3;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  CommonModelsCountryBuilder() {
    CommonModelsCountry._defaults(this);
  }

  CommonModelsCountryBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _code = $v.code;
      _countryCode = $v.countryCode;
      _currencyCode = $v.currencyCode;
      _flag = $v.flag;
      _id = $v.id;
      _isoCode2 = $v.isoCode2;
      _isoCode3 = $v.isoCode3;
      _name = $v.name;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CommonModelsCountry other) {
    _$v = other as _$CommonModelsCountry;
  }

  @override
  void update(void Function(CommonModelsCountryBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CommonModelsCountry build() => _build();

  _$CommonModelsCountry _build() {
    final _$result =
        _$v ??
        _$CommonModelsCountry._(
          code: code,
          countryCode: countryCode,
          currencyCode: currencyCode,
          flag: flag,
          id: id,
          isoCode2: isoCode2,
          isoCode3: isoCode3,
          name: name,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
