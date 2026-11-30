// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_product_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$GetProductRequest extends GetProductRequest {
  @override
  final String id;

  factory _$GetProductRequest([
    void Function(GetProductRequestBuilder)? updates,
  ]) => (GetProductRequestBuilder()..update(updates))._build();

  _$GetProductRequest._({required this.id}) : super._();
  @override
  GetProductRequest rebuild(void Function(GetProductRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GetProductRequestBuilder toBuilder() =>
      GetProductRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GetProductRequest && id == other.id;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'GetProductRequest',
    )..add('id', id)).toString();
  }
}

class GetProductRequestBuilder
    implements Builder<GetProductRequest, GetProductRequestBuilder> {
  _$GetProductRequest? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  GetProductRequestBuilder() {
    GetProductRequest._defaults(this);
  }

  GetProductRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GetProductRequest other) {
    _$v = other as _$GetProductRequest;
  }

  @override
  void update(void Function(GetProductRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GetProductRequest build() => _build();

  _$GetProductRequest _build() {
    final _$result =
        _$v ??
        _$GetProductRequest._(
          id: BuiltValueNullFieldError.checkNotNull(
            id,
            r'GetProductRequest',
            'id',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
