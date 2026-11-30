// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quick_checkout_shipping_methods_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$QuickCheckoutShippingMethodsResponse
    extends QuickCheckoutShippingMethodsResponse {
  @override
  final QuickCheckoutShippingMethodsData data;
  @override
  final String status;

  factory _$QuickCheckoutShippingMethodsResponse([
    void Function(QuickCheckoutShippingMethodsResponseBuilder)? updates,
  ]) =>
      (QuickCheckoutShippingMethodsResponseBuilder()..update(updates))._build();

  _$QuickCheckoutShippingMethodsResponse._({
    required this.data,
    required this.status,
  }) : super._();
  @override
  QuickCheckoutShippingMethodsResponse rebuild(
    void Function(QuickCheckoutShippingMethodsResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  QuickCheckoutShippingMethodsResponseBuilder toBuilder() =>
      QuickCheckoutShippingMethodsResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is QuickCheckoutShippingMethodsResponse &&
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
    return (newBuiltValueToStringHelper(r'QuickCheckoutShippingMethodsResponse')
          ..add('data', data)
          ..add('status', status))
        .toString();
  }
}

class QuickCheckoutShippingMethodsResponseBuilder
    implements
        Builder<
          QuickCheckoutShippingMethodsResponse,
          QuickCheckoutShippingMethodsResponseBuilder
        > {
  _$QuickCheckoutShippingMethodsResponse? _$v;

  QuickCheckoutShippingMethodsDataBuilder? _data;
  QuickCheckoutShippingMethodsDataBuilder get data =>
      _$this._data ??= QuickCheckoutShippingMethodsDataBuilder();
  set data(QuickCheckoutShippingMethodsDataBuilder? data) =>
      _$this._data = data;

  String? _status;
  String? get status => _$this._status;
  set status(String? status) => _$this._status = status;

  QuickCheckoutShippingMethodsResponseBuilder() {
    QuickCheckoutShippingMethodsResponse._defaults(this);
  }

  QuickCheckoutShippingMethodsResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _status = $v.status;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(QuickCheckoutShippingMethodsResponse other) {
    _$v = other as _$QuickCheckoutShippingMethodsResponse;
  }

  @override
  void update(
    void Function(QuickCheckoutShippingMethodsResponseBuilder)? updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  QuickCheckoutShippingMethodsResponse build() => _build();

  _$QuickCheckoutShippingMethodsResponse _build() {
    _$QuickCheckoutShippingMethodsResponse _$result;
    try {
      _$result =
          _$v ??
          _$QuickCheckoutShippingMethodsResponse._(
            data: data.build(),
            status: BuiltValueNullFieldError.checkNotNull(
              status,
              r'QuickCheckoutShippingMethodsResponse',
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
          r'QuickCheckoutShippingMethodsResponse',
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
