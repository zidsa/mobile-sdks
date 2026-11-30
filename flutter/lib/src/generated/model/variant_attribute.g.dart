// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'variant_attribute.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$VariantAttribute extends VariantAttribute {
  @override
  final String attributeId;
  @override
  final int? displayOrder;
  @override
  final String id;
  @override
  final String? name;
  @override
  final String slug;
  @override
  final String type;
  @override
  final String value;

  factory _$VariantAttribute([
    void Function(VariantAttributeBuilder)? updates,
  ]) => (VariantAttributeBuilder()..update(updates))._build();

  _$VariantAttribute._({
    required this.attributeId,
    this.displayOrder,
    required this.id,
    this.name,
    required this.slug,
    required this.type,
    required this.value,
  }) : super._();
  @override
  VariantAttribute rebuild(void Function(VariantAttributeBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  VariantAttributeBuilder toBuilder() =>
      VariantAttributeBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is VariantAttribute &&
        attributeId == other.attributeId &&
        displayOrder == other.displayOrder &&
        id == other.id &&
        name == other.name &&
        slug == other.slug &&
        type == other.type &&
        value == other.value;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, attributeId.hashCode);
    _$hash = $jc(_$hash, displayOrder.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, slug.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, value.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'VariantAttribute')
          ..add('attributeId', attributeId)
          ..add('displayOrder', displayOrder)
          ..add('id', id)
          ..add('name', name)
          ..add('slug', slug)
          ..add('type', type)
          ..add('value', value))
        .toString();
  }
}

class VariantAttributeBuilder
    implements Builder<VariantAttribute, VariantAttributeBuilder> {
  _$VariantAttribute? _$v;

  String? _attributeId;
  String? get attributeId => _$this._attributeId;
  set attributeId(String? attributeId) => _$this._attributeId = attributeId;

  int? _displayOrder;
  int? get displayOrder => _$this._displayOrder;
  set displayOrder(int? displayOrder) => _$this._displayOrder = displayOrder;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _slug;
  String? get slug => _$this._slug;
  set slug(String? slug) => _$this._slug = slug;

  String? _type;
  String? get type => _$this._type;
  set type(String? type) => _$this._type = type;

  String? _value;
  String? get value => _$this._value;
  set value(String? value) => _$this._value = value;

  VariantAttributeBuilder() {
    VariantAttribute._defaults(this);
  }

  VariantAttributeBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _attributeId = $v.attributeId;
      _displayOrder = $v.displayOrder;
      _id = $v.id;
      _name = $v.name;
      _slug = $v.slug;
      _type = $v.type;
      _value = $v.value;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(VariantAttribute other) {
    _$v = other as _$VariantAttribute;
  }

  @override
  void update(void Function(VariantAttributeBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  VariantAttribute build() => _build();

  _$VariantAttribute _build() {
    final _$result =
        _$v ??
        _$VariantAttribute._(
          attributeId: BuiltValueNullFieldError.checkNotNull(
            attributeId,
            r'VariantAttribute',
            'attributeId',
          ),
          displayOrder: displayOrder,
          id: BuiltValueNullFieldError.checkNotNull(
            id,
            r'VariantAttribute',
            'id',
          ),
          name: name,
          slug: BuiltValueNullFieldError.checkNotNull(
            slug,
            r'VariantAttribute',
            'slug',
          ),
          type: BuiltValueNullFieldError.checkNotNull(
            type,
            r'VariantAttribute',
            'type',
          ),
          value: BuiltValueNullFieldError.checkNotNull(
            value,
            r'VariantAttribute',
            'value',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
