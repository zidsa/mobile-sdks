// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recipient_address_recipient.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RecipientAddressRecipient extends RecipientAddressRecipient {
  @override
  final String? name;
  @override
  final String? telephone;

  factory _$RecipientAddressRecipient([
    void Function(RecipientAddressRecipientBuilder)? updates,
  ]) => (RecipientAddressRecipientBuilder()..update(updates))._build();

  _$RecipientAddressRecipient._({this.name, this.telephone}) : super._();
  @override
  RecipientAddressRecipient rebuild(
    void Function(RecipientAddressRecipientBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  RecipientAddressRecipientBuilder toBuilder() =>
      RecipientAddressRecipientBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RecipientAddressRecipient &&
        name == other.name &&
        telephone == other.telephone;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, telephone.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RecipientAddressRecipient')
          ..add('name', name)
          ..add('telephone', telephone))
        .toString();
  }
}

class RecipientAddressRecipientBuilder
    implements
        Builder<RecipientAddressRecipient, RecipientAddressRecipientBuilder> {
  _$RecipientAddressRecipient? _$v;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _telephone;
  String? get telephone => _$this._telephone;
  set telephone(String? telephone) => _$this._telephone = telephone;

  RecipientAddressRecipientBuilder() {
    RecipientAddressRecipient._defaults(this);
  }

  RecipientAddressRecipientBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _name = $v.name;
      _telephone = $v.telephone;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RecipientAddressRecipient other) {
    _$v = other as _$RecipientAddressRecipient;
  }

  @override
  void update(void Function(RecipientAddressRecipientBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RecipientAddressRecipient build() => _build();

  _$RecipientAddressRecipient _build() {
    final _$result =
        _$v ?? _$RecipientAddressRecipient._(name: name, telephone: telephone);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
