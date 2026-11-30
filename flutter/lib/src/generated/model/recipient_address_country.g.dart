// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recipient_address_country.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RecipientAddressCountry extends RecipientAddressCountry {
  @override
  final String? code;
  @override
  final int id;
  @override
  final String? name;

  factory _$RecipientAddressCountry([
    void Function(RecipientAddressCountryBuilder)? updates,
  ]) => (RecipientAddressCountryBuilder()..update(updates))._build();

  _$RecipientAddressCountry._({this.code, required this.id, this.name})
    : super._();
  @override
  RecipientAddressCountry rebuild(
    void Function(RecipientAddressCountryBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  RecipientAddressCountryBuilder toBuilder() =>
      RecipientAddressCountryBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RecipientAddressCountry &&
        code == other.code &&
        id == other.id &&
        name == other.name;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RecipientAddressCountry')
          ..add('code', code)
          ..add('id', id)
          ..add('name', name))
        .toString();
  }
}

class RecipientAddressCountryBuilder
    implements
        Builder<RecipientAddressCountry, RecipientAddressCountryBuilder> {
  _$RecipientAddressCountry? _$v;

  String? _code;
  String? get code => _$this._code;
  set code(String? code) => _$this._code = code;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  RecipientAddressCountryBuilder() {
    RecipientAddressCountry._defaults(this);
  }

  RecipientAddressCountryBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _code = $v.code;
      _id = $v.id;
      _name = $v.name;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RecipientAddressCountry other) {
    _$v = other as _$RecipientAddressCountry;
  }

  @override
  void update(void Function(RecipientAddressCountryBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RecipientAddressCountry build() => _build();

  _$RecipientAddressCountry _build() {
    final _$result =
        _$v ??
        _$RecipientAddressCountry._(
          code: code,
          id: BuiltValueNullFieldError.checkNotNull(
            id,
            r'RecipientAddressCountry',
            'id',
          ),
          name: name,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
