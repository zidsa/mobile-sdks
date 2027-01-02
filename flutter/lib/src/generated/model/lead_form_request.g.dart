// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lead_form_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$LeadFormRequest extends LeadFormRequest {
  @override
  final String mobile;
  @override
  final String name;

  factory _$LeadFormRequest([void Function(LeadFormRequestBuilder)? updates]) =>
      (LeadFormRequestBuilder()..update(updates))._build();

  _$LeadFormRequest._({required this.mobile, required this.name}) : super._();
  @override
  LeadFormRequest rebuild(void Function(LeadFormRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  LeadFormRequestBuilder toBuilder() => LeadFormRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is LeadFormRequest &&
        mobile == other.mobile &&
        name == other.name;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, mobile.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'LeadFormRequest')
          ..add('mobile', mobile)
          ..add('name', name))
        .toString();
  }
}

class LeadFormRequestBuilder
    implements Builder<LeadFormRequest, LeadFormRequestBuilder> {
  _$LeadFormRequest? _$v;

  String? _mobile;
  String? get mobile => _$this._mobile;
  set mobile(String? mobile) => _$this._mobile = mobile;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  LeadFormRequestBuilder() {
    LeadFormRequest._defaults(this);
  }

  LeadFormRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _mobile = $v.mobile;
      _name = $v.name;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(LeadFormRequest other) {
    _$v = other as _$LeadFormRequest;
  }

  @override
  void update(void Function(LeadFormRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  LeadFormRequest build() => _build();

  _$LeadFormRequest _build() {
    final _$result =
        _$v ??
        _$LeadFormRequest._(
          mobile: BuiltValueNullFieldError.checkNotNull(
            mobile,
            r'LeadFormRequest',
            'mobile',
          ),
          name: BuiltValueNullFieldError.checkNotNull(
            name,
            r'LeadFormRequest',
            'name',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
