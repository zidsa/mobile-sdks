// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_info.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$StockInfo extends StockInfo {
  @override
  final int? availableQuantity;
  @override
  final String id;
  @override
  final bool isAvailable;
  @override
  final bool isInfinite;
  @override
  final LocationInfo location;

  factory _$StockInfo([void Function(StockInfoBuilder)? updates]) =>
      (StockInfoBuilder()..update(updates))._build();

  _$StockInfo._({
    this.availableQuantity,
    required this.id,
    required this.isAvailable,
    required this.isInfinite,
    required this.location,
  }) : super._();
  @override
  StockInfo rebuild(void Function(StockInfoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  StockInfoBuilder toBuilder() => StockInfoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is StockInfo &&
        availableQuantity == other.availableQuantity &&
        id == other.id &&
        isAvailable == other.isAvailable &&
        isInfinite == other.isInfinite &&
        location == other.location;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, availableQuantity.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, isAvailable.hashCode);
    _$hash = $jc(_$hash, isInfinite.hashCode);
    _$hash = $jc(_$hash, location.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'StockInfo')
          ..add('availableQuantity', availableQuantity)
          ..add('id', id)
          ..add('isAvailable', isAvailable)
          ..add('isInfinite', isInfinite)
          ..add('location', location))
        .toString();
  }
}

class StockInfoBuilder implements Builder<StockInfo, StockInfoBuilder> {
  _$StockInfo? _$v;

  int? _availableQuantity;
  int? get availableQuantity => _$this._availableQuantity;
  set availableQuantity(int? availableQuantity) =>
      _$this._availableQuantity = availableQuantity;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  bool? _isAvailable;
  bool? get isAvailable => _$this._isAvailable;
  set isAvailable(bool? isAvailable) => _$this._isAvailable = isAvailable;

  bool? _isInfinite;
  bool? get isInfinite => _$this._isInfinite;
  set isInfinite(bool? isInfinite) => _$this._isInfinite = isInfinite;

  LocationInfoBuilder? _location;
  LocationInfoBuilder get location =>
      _$this._location ??= LocationInfoBuilder();
  set location(LocationInfoBuilder? location) => _$this._location = location;

  StockInfoBuilder() {
    StockInfo._defaults(this);
  }

  StockInfoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _availableQuantity = $v.availableQuantity;
      _id = $v.id;
      _isAvailable = $v.isAvailable;
      _isInfinite = $v.isInfinite;
      _location = $v.location.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(StockInfo other) {
    _$v = other as _$StockInfo;
  }

  @override
  void update(void Function(StockInfoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  StockInfo build() => _build();

  _$StockInfo _build() {
    _$StockInfo _$result;
    try {
      _$result =
          _$v ??
          _$StockInfo._(
            availableQuantity: availableQuantity,
            id: BuiltValueNullFieldError.checkNotNull(id, r'StockInfo', 'id'),
            isAvailable: BuiltValueNullFieldError.checkNotNull(
              isAvailable,
              r'StockInfo',
              'isAvailable',
            ),
            isInfinite: BuiltValueNullFieldError.checkNotNull(
              isInfinite,
              r'StockInfo',
              'isInfinite',
            ),
            location: location.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'location';
        location.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'StockInfo',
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
