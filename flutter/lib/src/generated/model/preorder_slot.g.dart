// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'preorder_slot.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PreorderSlot extends PreorderSlot {
  @override
  final int? available;
  @override
  final String? id;
  @override
  final bool? isUnlimited;

  factory _$PreorderSlot([void Function(PreorderSlotBuilder)? updates]) =>
      (PreorderSlotBuilder()..update(updates))._build();

  _$PreorderSlot._({this.available, this.id, this.isUnlimited}) : super._();
  @override
  PreorderSlot rebuild(void Function(PreorderSlotBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PreorderSlotBuilder toBuilder() => PreorderSlotBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PreorderSlot &&
        available == other.available &&
        id == other.id &&
        isUnlimited == other.isUnlimited;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, available.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, isUnlimited.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PreorderSlot')
          ..add('available', available)
          ..add('id', id)
          ..add('isUnlimited', isUnlimited))
        .toString();
  }
}

class PreorderSlotBuilder
    implements Builder<PreorderSlot, PreorderSlotBuilder> {
  _$PreorderSlot? _$v;

  int? _available;
  int? get available => _$this._available;
  set available(int? available) => _$this._available = available;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  bool? _isUnlimited;
  bool? get isUnlimited => _$this._isUnlimited;
  set isUnlimited(bool? isUnlimited) => _$this._isUnlimited = isUnlimited;

  PreorderSlotBuilder() {
    PreorderSlot._defaults(this);
  }

  PreorderSlotBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _available = $v.available;
      _id = $v.id;
      _isUnlimited = $v.isUnlimited;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PreorderSlot other) {
    _$v = other as _$PreorderSlot;
  }

  @override
  void update(void Function(PreorderSlotBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PreorderSlot build() => _build();

  _$PreorderSlot _build() {
    final _$result =
        _$v ??
        _$PreorderSlot._(
          available: available,
          id: id,
          isUnlimited: isUnlimited,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
