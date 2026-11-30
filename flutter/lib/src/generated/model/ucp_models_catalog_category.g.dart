// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ucp_models_catalog_category.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const UcpModelsCatalogCategoryTaxonomyEnum
_$ucpModelsCatalogCategoryTaxonomyEnum_merchant =
    const UcpModelsCatalogCategoryTaxonomyEnum._('merchant');

UcpModelsCatalogCategoryTaxonomyEnum
_$ucpModelsCatalogCategoryTaxonomyEnumValueOf(String name) {
  switch (name) {
    case 'merchant':
      return _$ucpModelsCatalogCategoryTaxonomyEnum_merchant;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<UcpModelsCatalogCategoryTaxonomyEnum>
_$ucpModelsCatalogCategoryTaxonomyEnumValues =
    BuiltSet<UcpModelsCatalogCategoryTaxonomyEnum>(
      const <UcpModelsCatalogCategoryTaxonomyEnum>[
        _$ucpModelsCatalogCategoryTaxonomyEnum_merchant,
      ],
    );

Serializer<UcpModelsCatalogCategoryTaxonomyEnum>
_$ucpModelsCatalogCategoryTaxonomyEnumSerializer =
    _$UcpModelsCatalogCategoryTaxonomyEnumSerializer();

class _$UcpModelsCatalogCategoryTaxonomyEnumSerializer
    implements PrimitiveSerializer<UcpModelsCatalogCategoryTaxonomyEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'merchant': 'merchant',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'merchant': 'merchant',
  };

  @override
  final Iterable<Type> types = const <Type>[
    UcpModelsCatalogCategoryTaxonomyEnum,
  ];
  @override
  final String wireName = 'UcpModelsCatalogCategoryTaxonomyEnum';

  @override
  Object serialize(
    Serializers serializers,
    UcpModelsCatalogCategoryTaxonomyEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  UcpModelsCatalogCategoryTaxonomyEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => UcpModelsCatalogCategoryTaxonomyEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$UcpModelsCatalogCategory extends UcpModelsCatalogCategory {
  @override
  final UcpModelsCatalogCategoryTaxonomyEnum? taxonomy;
  @override
  final String value;

  factory _$UcpModelsCatalogCategory([
    void Function(UcpModelsCatalogCategoryBuilder)? updates,
  ]) => (UcpModelsCatalogCategoryBuilder()..update(updates))._build();

  _$UcpModelsCatalogCategory._({this.taxonomy, required this.value})
    : super._();
  @override
  UcpModelsCatalogCategory rebuild(
    void Function(UcpModelsCatalogCategoryBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  UcpModelsCatalogCategoryBuilder toBuilder() =>
      UcpModelsCatalogCategoryBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UcpModelsCatalogCategory &&
        taxonomy == other.taxonomy &&
        value == other.value;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, taxonomy.hashCode);
    _$hash = $jc(_$hash, value.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'UcpModelsCatalogCategory')
          ..add('taxonomy', taxonomy)
          ..add('value', value))
        .toString();
  }
}

class UcpModelsCatalogCategoryBuilder
    implements
        Builder<UcpModelsCatalogCategory, UcpModelsCatalogCategoryBuilder> {
  _$UcpModelsCatalogCategory? _$v;

  UcpModelsCatalogCategoryTaxonomyEnum? _taxonomy;
  UcpModelsCatalogCategoryTaxonomyEnum? get taxonomy => _$this._taxonomy;
  set taxonomy(UcpModelsCatalogCategoryTaxonomyEnum? taxonomy) =>
      _$this._taxonomy = taxonomy;

  String? _value;
  String? get value => _$this._value;
  set value(String? value) => _$this._value = value;

  UcpModelsCatalogCategoryBuilder() {
    UcpModelsCatalogCategory._defaults(this);
  }

  UcpModelsCatalogCategoryBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _taxonomy = $v.taxonomy;
      _value = $v.value;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UcpModelsCatalogCategory other) {
    _$v = other as _$UcpModelsCatalogCategory;
  }

  @override
  void update(void Function(UcpModelsCatalogCategoryBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UcpModelsCatalogCategory build() => _build();

  _$UcpModelsCatalogCategory _build() {
    final _$result =
        _$v ??
        _$UcpModelsCatalogCategory._(
          taxonomy: taxonomy,
          value: BuiltValueNullFieldError.checkNotNull(
            value,
            r'UcpModelsCatalogCategory',
            'value',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
