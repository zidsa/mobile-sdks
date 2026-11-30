// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recipient_address_city.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RecipientAddressCity extends RecipientAddressCity {
  @override
  final int id;
  @override
  final String? name;

  factory _$RecipientAddressCity([
    void Function(RecipientAddressCityBuilder)? updates,
  ]) => (RecipientAddressCityBuilder()..update(updates))._build();

  _$RecipientAddressCity._({required this.id, this.name}) : super._();
  @override
  RecipientAddressCity rebuild(
    void Function(RecipientAddressCityBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  RecipientAddressCityBuilder toBuilder() =>
      RecipientAddressCityBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RecipientAddressCity &&
        id == other.id &&
        name == other.name;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RecipientAddressCity')
          ..add('id', id)
          ..add('name', name))
        .toString();
  }
}

class RecipientAddressCityBuilder
    implements Builder<RecipientAddressCity, RecipientAddressCityBuilder> {
  _$RecipientAddressCity? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  RecipientAddressCityBuilder() {
    RecipientAddressCity._defaults(this);
  }

  RecipientAddressCityBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RecipientAddressCity other) {
    _$v = other as _$RecipientAddressCity;
  }

  @override
  void update(void Function(RecipientAddressCityBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RecipientAddressCity build() => _build();

  _$RecipientAddressCity _build() {
    final _$result =
        _$v ??
        _$RecipientAddressCity._(
          id: BuiltValueNullFieldError.checkNotNull(
            id,
            r'RecipientAddressCity',
            'id',
          ),
          name: name,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
