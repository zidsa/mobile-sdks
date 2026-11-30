// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recipient_address_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RecipientAddressResponse extends RecipientAddressResponse {
  @override
  final RecipientAddressDetails address;
  @override
  final RecipientAddressCity city;
  @override
  final RecipientAddressCountry country;
  @override
  final RecipientAddressRecipient recipient;
  @override
  final bool requiresRecipientAddress;
  @override
  final RecipientAddressStore store;

  factory _$RecipientAddressResponse([
    void Function(RecipientAddressResponseBuilder)? updates,
  ]) => (RecipientAddressResponseBuilder()..update(updates))._build();

  _$RecipientAddressResponse._({
    required this.address,
    required this.city,
    required this.country,
    required this.recipient,
    required this.requiresRecipientAddress,
    required this.store,
  }) : super._();
  @override
  RecipientAddressResponse rebuild(
    void Function(RecipientAddressResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  RecipientAddressResponseBuilder toBuilder() =>
      RecipientAddressResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RecipientAddressResponse &&
        address == other.address &&
        city == other.city &&
        country == other.country &&
        recipient == other.recipient &&
        requiresRecipientAddress == other.requiresRecipientAddress &&
        store == other.store;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, address.hashCode);
    _$hash = $jc(_$hash, city.hashCode);
    _$hash = $jc(_$hash, country.hashCode);
    _$hash = $jc(_$hash, recipient.hashCode);
    _$hash = $jc(_$hash, requiresRecipientAddress.hashCode);
    _$hash = $jc(_$hash, store.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RecipientAddressResponse')
          ..add('address', address)
          ..add('city', city)
          ..add('country', country)
          ..add('recipient', recipient)
          ..add('requiresRecipientAddress', requiresRecipientAddress)
          ..add('store', store))
        .toString();
  }
}

class RecipientAddressResponseBuilder
    implements
        Builder<RecipientAddressResponse, RecipientAddressResponseBuilder> {
  _$RecipientAddressResponse? _$v;

  RecipientAddressDetailsBuilder? _address;
  RecipientAddressDetailsBuilder get address =>
      _$this._address ??= RecipientAddressDetailsBuilder();
  set address(RecipientAddressDetailsBuilder? address) =>
      _$this._address = address;

  RecipientAddressCityBuilder? _city;
  RecipientAddressCityBuilder get city =>
      _$this._city ??= RecipientAddressCityBuilder();
  set city(RecipientAddressCityBuilder? city) => _$this._city = city;

  RecipientAddressCountryBuilder? _country;
  RecipientAddressCountryBuilder get country =>
      _$this._country ??= RecipientAddressCountryBuilder();
  set country(RecipientAddressCountryBuilder? country) =>
      _$this._country = country;

  RecipientAddressRecipientBuilder? _recipient;
  RecipientAddressRecipientBuilder get recipient =>
      _$this._recipient ??= RecipientAddressRecipientBuilder();
  set recipient(RecipientAddressRecipientBuilder? recipient) =>
      _$this._recipient = recipient;

  bool? _requiresRecipientAddress;
  bool? get requiresRecipientAddress => _$this._requiresRecipientAddress;
  set requiresRecipientAddress(bool? requiresRecipientAddress) =>
      _$this._requiresRecipientAddress = requiresRecipientAddress;

  RecipientAddressStoreBuilder? _store;
  RecipientAddressStoreBuilder get store =>
      _$this._store ??= RecipientAddressStoreBuilder();
  set store(RecipientAddressStoreBuilder? store) => _$this._store = store;

  RecipientAddressResponseBuilder() {
    RecipientAddressResponse._defaults(this);
  }

  RecipientAddressResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _address = $v.address.toBuilder();
      _city = $v.city.toBuilder();
      _country = $v.country.toBuilder();
      _recipient = $v.recipient.toBuilder();
      _requiresRecipientAddress = $v.requiresRecipientAddress;
      _store = $v.store.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RecipientAddressResponse other) {
    _$v = other as _$RecipientAddressResponse;
  }

  @override
  void update(void Function(RecipientAddressResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RecipientAddressResponse build() => _build();

  _$RecipientAddressResponse _build() {
    _$RecipientAddressResponse _$result;
    try {
      _$result =
          _$v ??
          _$RecipientAddressResponse._(
            address: address.build(),
            city: city.build(),
            country: country.build(),
            recipient: recipient.build(),
            requiresRecipientAddress: BuiltValueNullFieldError.checkNotNull(
              requiresRecipientAddress,
              r'RecipientAddressResponse',
              'requiresRecipientAddress',
            ),
            store: store.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'address';
        address.build();
        _$failedField = 'city';
        city.build();
        _$failedField = 'country';
        country.build();
        _$failedField = 'recipient';
        recipient.build();

        _$failedField = 'store';
        store.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'RecipientAddressResponse',
          _$failedField,
          e.toString(),
        );
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
