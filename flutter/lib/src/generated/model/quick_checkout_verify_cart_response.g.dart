// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quick_checkout_verify_cart_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$QuickCheckoutVerifyCartResponse
    extends QuickCheckoutVerifyCartResponse {
  @override
  final QuickCheckoutVerifyCartData data;
  @override
  final String status;

  factory _$QuickCheckoutVerifyCartResponse([
    void Function(QuickCheckoutVerifyCartResponseBuilder)? updates,
  ]) => (QuickCheckoutVerifyCartResponseBuilder()..update(updates))._build();

  _$QuickCheckoutVerifyCartResponse._({
    required this.data,
    required this.status,
  }) : super._();
  @override
  QuickCheckoutVerifyCartResponse rebuild(
    void Function(QuickCheckoutVerifyCartResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  QuickCheckoutVerifyCartResponseBuilder toBuilder() =>
      QuickCheckoutVerifyCartResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is QuickCheckoutVerifyCartResponse &&
        data == other.data &&
        status == other.status;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, data.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'QuickCheckoutVerifyCartResponse')
          ..add('data', data)
          ..add('status', status))
        .toString();
  }
}

class QuickCheckoutVerifyCartResponseBuilder
    implements
        Builder<
          QuickCheckoutVerifyCartResponse,
          QuickCheckoutVerifyCartResponseBuilder
        > {
  _$QuickCheckoutVerifyCartResponse? _$v;

  QuickCheckoutVerifyCartDataBuilder? _data;
  QuickCheckoutVerifyCartDataBuilder get data =>
      _$this._data ??= QuickCheckoutVerifyCartDataBuilder();
  set data(QuickCheckoutVerifyCartDataBuilder? data) => _$this._data = data;

  String? _status;
  String? get status => _$this._status;
  set status(String? status) => _$this._status = status;

  QuickCheckoutVerifyCartResponseBuilder() {
    QuickCheckoutVerifyCartResponse._defaults(this);
  }

  QuickCheckoutVerifyCartResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _status = $v.status;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(QuickCheckoutVerifyCartResponse other) {
    _$v = other as _$QuickCheckoutVerifyCartResponse;
  }

  @override
  void update(void Function(QuickCheckoutVerifyCartResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  QuickCheckoutVerifyCartResponse build() => _build();

  _$QuickCheckoutVerifyCartResponse _build() {
    _$QuickCheckoutVerifyCartResponse _$result;
    try {
      _$result =
          _$v ??
          _$QuickCheckoutVerifyCartResponse._(
            data: data.build(),
            status: BuiltValueNullFieldError.checkNotNull(
              status,
              r'QuickCheckoutVerifyCartResponse',
              'status',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'QuickCheckoutVerifyCartResponse',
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
