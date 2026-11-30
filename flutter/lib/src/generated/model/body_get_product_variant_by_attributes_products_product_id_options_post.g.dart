// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'body_get_product_variant_by_attributes_products_product_id_options_post.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BodyGetProductVariantByAttributesProductsProductIdOptionsPost
    extends BodyGetProductVariantByAttributesProductsProductIdOptionsPost {
  @override
  final BuiltMap<String, String>? attributes;
  @override
  final BuiltList<String>? inputFields;
  @override
  final BuiltMap<String, JsonObject?>? optionFields;

  factory _$BodyGetProductVariantByAttributesProductsProductIdOptionsPost([
    void Function(
      BodyGetProductVariantByAttributesProductsProductIdOptionsPostBuilder,
    )?
    updates,
  ]) =>
      (BodyGetProductVariantByAttributesProductsProductIdOptionsPostBuilder()
            ..update(updates))
          ._build();

  _$BodyGetProductVariantByAttributesProductsProductIdOptionsPost._({
    this.attributes,
    this.inputFields,
    this.optionFields,
  }) : super._();
  @override
  BodyGetProductVariantByAttributesProductsProductIdOptionsPost rebuild(
    void Function(
      BodyGetProductVariantByAttributesProductsProductIdOptionsPostBuilder,
    )
    updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  BodyGetProductVariantByAttributesProductsProductIdOptionsPostBuilder
  toBuilder() =>
      BodyGetProductVariantByAttributesProductsProductIdOptionsPostBuilder()
        ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other
            is BodyGetProductVariantByAttributesProductsProductIdOptionsPost &&
        attributes == other.attributes &&
        inputFields == other.inputFields &&
        optionFields == other.optionFields;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, attributes.hashCode);
    _$hash = $jc(_$hash, inputFields.hashCode);
    _$hash = $jc(_$hash, optionFields.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'BodyGetProductVariantByAttributesProductsProductIdOptionsPost',
          )
          ..add('attributes', attributes)
          ..add('inputFields', inputFields)
          ..add('optionFields', optionFields))
        .toString();
  }
}

class BodyGetProductVariantByAttributesProductsProductIdOptionsPostBuilder
    implements
        Builder<
          BodyGetProductVariantByAttributesProductsProductIdOptionsPost,
          BodyGetProductVariantByAttributesProductsProductIdOptionsPostBuilder
        > {
  _$BodyGetProductVariantByAttributesProductsProductIdOptionsPost? _$v;

  MapBuilder<String, String>? _attributes;
  MapBuilder<String, String> get attributes =>
      _$this._attributes ??= MapBuilder<String, String>();
  set attributes(MapBuilder<String, String>? attributes) =>
      _$this._attributes = attributes;

  ListBuilder<String>? _inputFields;
  ListBuilder<String> get inputFields =>
      _$this._inputFields ??= ListBuilder<String>();
  set inputFields(ListBuilder<String>? inputFields) =>
      _$this._inputFields = inputFields;

  MapBuilder<String, JsonObject?>? _optionFields;
  MapBuilder<String, JsonObject?> get optionFields =>
      _$this._optionFields ??= MapBuilder<String, JsonObject?>();
  set optionFields(MapBuilder<String, JsonObject?>? optionFields) =>
      _$this._optionFields = optionFields;

  BodyGetProductVariantByAttributesProductsProductIdOptionsPostBuilder() {
    BodyGetProductVariantByAttributesProductsProductIdOptionsPost._defaults(
      this,
    );
  }

  BodyGetProductVariantByAttributesProductsProductIdOptionsPostBuilder
  get _$this {
    final $v = _$v;
    if ($v != null) {
      _attributes = $v.attributes?.toBuilder();
      _inputFields = $v.inputFields?.toBuilder();
      _optionFields = $v.optionFields?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(
    BodyGetProductVariantByAttributesProductsProductIdOptionsPost other,
  ) {
    _$v =
        other
            as _$BodyGetProductVariantByAttributesProductsProductIdOptionsPost;
  }

  @override
  void update(
    void Function(
      BodyGetProductVariantByAttributesProductsProductIdOptionsPostBuilder,
    )?
    updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  BodyGetProductVariantByAttributesProductsProductIdOptionsPost build() =>
      _build();

  _$BodyGetProductVariantByAttributesProductsProductIdOptionsPost _build() {
    _$BodyGetProductVariantByAttributesProductsProductIdOptionsPost _$result;
    try {
      _$result =
          _$v ??
          _$BodyGetProductVariantByAttributesProductsProductIdOptionsPost._(
            attributes: _attributes?.build(),
            inputFields: _inputFields?.build(),
            optionFields: _optionFields?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'attributes';
        _attributes?.build();
        _$failedField = 'inputFields';
        _inputFields?.build();
        _$failedField = 'optionFields';
        _optionFields?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'BodyGetProductVariantByAttributesProductsProductIdOptionsPost',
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
