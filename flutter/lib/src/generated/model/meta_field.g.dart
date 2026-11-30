// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meta_field.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$MetaField extends MetaField {
  @override
  final String? dataType;
  @override
  final int? displayOrder;
  @override
  final String id;
  @override
  final BuiltMap<String, JsonObject?> name;
  @override
  final String? slug;
  @override
  final JsonObject? value;

  factory _$MetaField([void Function(MetaFieldBuilder)? updates]) =>
      (MetaFieldBuilder()..update(updates))._build();

  _$MetaField._({
    this.dataType,
    this.displayOrder,
    required this.id,
    required this.name,
    this.slug,
    this.value,
  }) : super._();
  @override
  MetaField rebuild(void Function(MetaFieldBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  MetaFieldBuilder toBuilder() => MetaFieldBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is MetaField &&
        dataType == other.dataType &&
        displayOrder == other.displayOrder &&
        id == other.id &&
        name == other.name &&
        slug == other.slug &&
        value == other.value;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, dataType.hashCode);
    _$hash = $jc(_$hash, displayOrder.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, slug.hashCode);
    _$hash = $jc(_$hash, value.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'MetaField')
          ..add('dataType', dataType)
          ..add('displayOrder', displayOrder)
          ..add('id', id)
          ..add('name', name)
          ..add('slug', slug)
          ..add('value', value))
        .toString();
  }
}

class MetaFieldBuilder implements Builder<MetaField, MetaFieldBuilder> {
  _$MetaField? _$v;

  String? _dataType;
  String? get dataType => _$this._dataType;
  set dataType(String? dataType) => _$this._dataType = dataType;

  int? _displayOrder;
  int? get displayOrder => _$this._displayOrder;
  set displayOrder(int? displayOrder) => _$this._displayOrder = displayOrder;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  MapBuilder<String, JsonObject?>? _name;
  MapBuilder<String, JsonObject?> get name =>
      _$this._name ??= MapBuilder<String, JsonObject?>();
  set name(MapBuilder<String, JsonObject?>? name) => _$this._name = name;

  String? _slug;
  String? get slug => _$this._slug;
  set slug(String? slug) => _$this._slug = slug;

  JsonObject? _value;
  JsonObject? get value => _$this._value;
  set value(JsonObject? value) => _$this._value = value;

  MetaFieldBuilder() {
    MetaField._defaults(this);
  }

  MetaFieldBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _dataType = $v.dataType;
      _displayOrder = $v.displayOrder;
      _id = $v.id;
      _name = $v.name.toBuilder();
      _slug = $v.slug;
      _value = $v.value;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(MetaField other) {
    _$v = other as _$MetaField;
  }

  @override
  void update(void Function(MetaFieldBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  MetaField build() => _build();

  _$MetaField _build() {
    _$MetaField _$result;
    try {
      _$result =
          _$v ??
          _$MetaField._(
            dataType: dataType,
            displayOrder: displayOrder,
            id: BuiltValueNullFieldError.checkNotNull(id, r'MetaField', 'id'),
            name: name.build(),
            slug: slug,
            value: value,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'name';
        name.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'MetaField',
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
