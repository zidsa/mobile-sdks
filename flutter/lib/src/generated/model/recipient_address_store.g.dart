// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recipient_address_store.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RecipientAddressStore extends RecipientAddressStore {
  @override
  final int id;
  @override
  final String? name;
  @override
  final String? url;

  factory _$RecipientAddressStore([
    void Function(RecipientAddressStoreBuilder)? updates,
  ]) => (RecipientAddressStoreBuilder()..update(updates))._build();

  _$RecipientAddressStore._({required this.id, this.name, this.url})
    : super._();
  @override
  RecipientAddressStore rebuild(
    void Function(RecipientAddressStoreBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  RecipientAddressStoreBuilder toBuilder() =>
      RecipientAddressStoreBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RecipientAddressStore &&
        id == other.id &&
        name == other.name &&
        url == other.url;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, url.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RecipientAddressStore')
          ..add('id', id)
          ..add('name', name)
          ..add('url', url))
        .toString();
  }
}

class RecipientAddressStoreBuilder
    implements Builder<RecipientAddressStore, RecipientAddressStoreBuilder> {
  _$RecipientAddressStore? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _url;
  String? get url => _$this._url;
  set url(String? url) => _$this._url = url;

  RecipientAddressStoreBuilder() {
    RecipientAddressStore._defaults(this);
  }

  RecipientAddressStoreBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _url = $v.url;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RecipientAddressStore other) {
    _$v = other as _$RecipientAddressStore;
  }

  @override
  void update(void Function(RecipientAddressStoreBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RecipientAddressStore build() => _build();

  _$RecipientAddressStore _build() {
    final _$result =
        _$v ??
        _$RecipientAddressStore._(
          id: BuiltValueNullFieldError.checkNotNull(
            id,
            r'RecipientAddressStore',
            'id',
          ),
          name: name,
          url: url,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
