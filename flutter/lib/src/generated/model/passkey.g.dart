// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'passkey.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Passkey extends Passkey {
  @override
  final DateTime createdAt;
  @override
  final String id;
  @override
  final DateTime? lastUsedAt;
  @override
  final String? name;

  factory _$Passkey([void Function(PasskeyBuilder)? updates]) =>
      (PasskeyBuilder()..update(updates))._build();

  _$Passkey._({
    required this.createdAt,
    required this.id,
    this.lastUsedAt,
    this.name,
  }) : super._();
  @override
  Passkey rebuild(void Function(PasskeyBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PasskeyBuilder toBuilder() => PasskeyBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Passkey &&
        createdAt == other.createdAt &&
        id == other.id &&
        lastUsedAt == other.lastUsedAt &&
        name == other.name;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, lastUsedAt.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Passkey')
          ..add('createdAt', createdAt)
          ..add('id', id)
          ..add('lastUsedAt', lastUsedAt)
          ..add('name', name))
        .toString();
  }
}

class PasskeyBuilder implements Builder<Passkey, PasskeyBuilder> {
  _$Passkey? _$v;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  DateTime? _lastUsedAt;
  DateTime? get lastUsedAt => _$this._lastUsedAt;
  set lastUsedAt(DateTime? lastUsedAt) => _$this._lastUsedAt = lastUsedAt;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  PasskeyBuilder() {
    Passkey._defaults(this);
  }

  PasskeyBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _createdAt = $v.createdAt;
      _id = $v.id;
      _lastUsedAt = $v.lastUsedAt;
      _name = $v.name;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Passkey other) {
    _$v = other as _$Passkey;
  }

  @override
  void update(void Function(PasskeyBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Passkey build() => _build();

  _$Passkey _build() {
    final _$result =
        _$v ??
        _$Passkey._(
          createdAt: BuiltValueNullFieldError.checkNotNull(
            createdAt,
            r'Passkey',
            'createdAt',
          ),
          id: BuiltValueNullFieldError.checkNotNull(id, r'Passkey', 'id'),
          lastUsedAt: lastUsedAt,
          name: name,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
