// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'consignee_meta.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ConsigneeMeta extends ConsigneeMeta {
  @override
  final String? additionalNumber;
  @override
  final String? buildingNumber;
  @override
  final String? postcode;

  factory _$ConsigneeMeta([void Function(ConsigneeMetaBuilder)? updates]) =>
      (ConsigneeMetaBuilder()..update(updates))._build();

  _$ConsigneeMeta._({this.additionalNumber, this.buildingNumber, this.postcode})
    : super._();
  @override
  ConsigneeMeta rebuild(void Function(ConsigneeMetaBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ConsigneeMetaBuilder toBuilder() => ConsigneeMetaBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ConsigneeMeta &&
        additionalNumber == other.additionalNumber &&
        buildingNumber == other.buildingNumber &&
        postcode == other.postcode;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, additionalNumber.hashCode);
    _$hash = $jc(_$hash, buildingNumber.hashCode);
    _$hash = $jc(_$hash, postcode.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ConsigneeMeta')
          ..add('additionalNumber', additionalNumber)
          ..add('buildingNumber', buildingNumber)
          ..add('postcode', postcode))
        .toString();
  }
}

class ConsigneeMetaBuilder
    implements Builder<ConsigneeMeta, ConsigneeMetaBuilder> {
  _$ConsigneeMeta? _$v;

  String? _additionalNumber;
  String? get additionalNumber => _$this._additionalNumber;
  set additionalNumber(String? additionalNumber) =>
      _$this._additionalNumber = additionalNumber;

  String? _buildingNumber;
  String? get buildingNumber => _$this._buildingNumber;
  set buildingNumber(String? buildingNumber) =>
      _$this._buildingNumber = buildingNumber;

  String? _postcode;
  String? get postcode => _$this._postcode;
  set postcode(String? postcode) => _$this._postcode = postcode;

  ConsigneeMetaBuilder() {
    ConsigneeMeta._defaults(this);
  }

  ConsigneeMetaBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _additionalNumber = $v.additionalNumber;
      _buildingNumber = $v.buildingNumber;
      _postcode = $v.postcode;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ConsigneeMeta other) {
    _$v = other as _$ConsigneeMeta;
  }

  @override
  void update(void Function(ConsigneeMetaBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ConsigneeMeta build() => _build();

  _$ConsigneeMeta _build() {
    final _$result =
        _$v ??
        _$ConsigneeMeta._(
          additionalNumber: additionalNumber,
          buildingNumber: buildingNumber,
          postcode: postcode,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
