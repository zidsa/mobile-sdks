// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'passkey_setup_availability_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PasskeySetupAvailabilityResponse
    extends PasskeySetupAvailabilityResponse {
  @override
  final bool available;
  @override
  final int? customerId;

  factory _$PasskeySetupAvailabilityResponse([
    void Function(PasskeySetupAvailabilityResponseBuilder)? updates,
  ]) => (PasskeySetupAvailabilityResponseBuilder()..update(updates))._build();

  _$PasskeySetupAvailabilityResponse._({
    required this.available,
    this.customerId,
  }) : super._();
  @override
  PasskeySetupAvailabilityResponse rebuild(
    void Function(PasskeySetupAvailabilityResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  PasskeySetupAvailabilityResponseBuilder toBuilder() =>
      PasskeySetupAvailabilityResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PasskeySetupAvailabilityResponse &&
        available == other.available &&
        customerId == other.customerId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, available.hashCode);
    _$hash = $jc(_$hash, customerId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PasskeySetupAvailabilityResponse')
          ..add('available', available)
          ..add('customerId', customerId))
        .toString();
  }
}

class PasskeySetupAvailabilityResponseBuilder
    implements
        Builder<
          PasskeySetupAvailabilityResponse,
          PasskeySetupAvailabilityResponseBuilder
        > {
  _$PasskeySetupAvailabilityResponse? _$v;

  bool? _available;
  bool? get available => _$this._available;
  set available(bool? available) => _$this._available = available;

  int? _customerId;
  int? get customerId => _$this._customerId;
  set customerId(int? customerId) => _$this._customerId = customerId;

  PasskeySetupAvailabilityResponseBuilder() {
    PasskeySetupAvailabilityResponse._defaults(this);
  }

  PasskeySetupAvailabilityResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _available = $v.available;
      _customerId = $v.customerId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PasskeySetupAvailabilityResponse other) {
    _$v = other as _$PasskeySetupAvailabilityResponse;
  }

  @override
  void update(void Function(PasskeySetupAvailabilityResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PasskeySetupAvailabilityResponse build() => _build();

  _$PasskeySetupAvailabilityResponse _build() {
    final _$result =
        _$v ??
        _$PasskeySetupAvailabilityResponse._(
          available: BuiltValueNullFieldError.checkNotNull(
            available,
            r'PasskeySetupAvailabilityResponse',
            'available',
          ),
          customerId: customerId,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
