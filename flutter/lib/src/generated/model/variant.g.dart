// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'variant.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Variant extends Variant {
  @override
  final UcpModelsCatalogAvailability availability;
  @override
  final Description description;
  @override
  final String id;
  @override
  final BuiltList<InputCorrelation>? inputs;
  @override
  final Price? listPrice;
  @override
  final BuiltList<Media>? media;
  @override
  final BuiltList<SelectedOption>? options;
  @override
  final Price price;
  @override
  final String? sku;
  @override
  final String title;

  factory _$Variant([void Function(VariantBuilder)? updates]) =>
      (VariantBuilder()..update(updates))._build();

  _$Variant._({
    required this.availability,
    required this.description,
    required this.id,
    this.inputs,
    this.listPrice,
    this.media,
    this.options,
    required this.price,
    this.sku,
    required this.title,
  }) : super._();
  @override
  Variant rebuild(void Function(VariantBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  VariantBuilder toBuilder() => VariantBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Variant &&
        availability == other.availability &&
        description == other.description &&
        id == other.id &&
        inputs == other.inputs &&
        listPrice == other.listPrice &&
        media == other.media &&
        options == other.options &&
        price == other.price &&
        sku == other.sku &&
        title == other.title;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, availability.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, inputs.hashCode);
    _$hash = $jc(_$hash, listPrice.hashCode);
    _$hash = $jc(_$hash, media.hashCode);
    _$hash = $jc(_$hash, options.hashCode);
    _$hash = $jc(_$hash, price.hashCode);
    _$hash = $jc(_$hash, sku.hashCode);
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Variant')
          ..add('availability', availability)
          ..add('description', description)
          ..add('id', id)
          ..add('inputs', inputs)
          ..add('listPrice', listPrice)
          ..add('media', media)
          ..add('options', options)
          ..add('price', price)
          ..add('sku', sku)
          ..add('title', title))
        .toString();
  }
}

class VariantBuilder implements Builder<Variant, VariantBuilder> {
  _$Variant? _$v;

  UcpModelsCatalogAvailabilityBuilder? _availability;
  UcpModelsCatalogAvailabilityBuilder get availability =>
      _$this._availability ??= UcpModelsCatalogAvailabilityBuilder();
  set availability(UcpModelsCatalogAvailabilityBuilder? availability) =>
      _$this._availability = availability;

  DescriptionBuilder? _description;
  DescriptionBuilder get description =>
      _$this._description ??= DescriptionBuilder();
  set description(DescriptionBuilder? description) =>
      _$this._description = description;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  ListBuilder<InputCorrelation>? _inputs;
  ListBuilder<InputCorrelation> get inputs =>
      _$this._inputs ??= ListBuilder<InputCorrelation>();
  set inputs(ListBuilder<InputCorrelation>? inputs) => _$this._inputs = inputs;

  PriceBuilder? _listPrice;
  PriceBuilder get listPrice => _$this._listPrice ??= PriceBuilder();
  set listPrice(PriceBuilder? listPrice) => _$this._listPrice = listPrice;

  ListBuilder<Media>? _media;
  ListBuilder<Media> get media => _$this._media ??= ListBuilder<Media>();
  set media(ListBuilder<Media>? media) => _$this._media = media;

  ListBuilder<SelectedOption>? _options;
  ListBuilder<SelectedOption> get options =>
      _$this._options ??= ListBuilder<SelectedOption>();
  set options(ListBuilder<SelectedOption>? options) =>
      _$this._options = options;

  PriceBuilder? _price;
  PriceBuilder get price => _$this._price ??= PriceBuilder();
  set price(PriceBuilder? price) => _$this._price = price;

  String? _sku;
  String? get sku => _$this._sku;
  set sku(String? sku) => _$this._sku = sku;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  VariantBuilder() {
    Variant._defaults(this);
  }

  VariantBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _availability = $v.availability.toBuilder();
      _description = $v.description.toBuilder();
      _id = $v.id;
      _inputs = $v.inputs?.toBuilder();
      _listPrice = $v.listPrice?.toBuilder();
      _media = $v.media?.toBuilder();
      _options = $v.options?.toBuilder();
      _price = $v.price.toBuilder();
      _sku = $v.sku;
      _title = $v.title;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Variant other) {
    _$v = other as _$Variant;
  }

  @override
  void update(void Function(VariantBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Variant build() => _build();

  _$Variant _build() {
    _$Variant _$result;
    try {
      _$result =
          _$v ??
          _$Variant._(
            availability: availability.build(),
            description: description.build(),
            id: BuiltValueNullFieldError.checkNotNull(id, r'Variant', 'id'),
            inputs: _inputs?.build(),
            listPrice: _listPrice?.build(),
            media: _media?.build(),
            options: _options?.build(),
            price: price.build(),
            sku: sku,
            title: BuiltValueNullFieldError.checkNotNull(
              title,
              r'Variant',
              'title',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'availability';
        availability.build();
        _$failedField = 'description';
        description.build();

        _$failedField = 'inputs';
        _inputs?.build();
        _$failedField = 'listPrice';
        _listPrice?.build();
        _$failedField = 'media';
        _media?.build();
        _$failedField = 'options';
        _options?.build();
        _$failedField = 'price';
        price.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'Variant',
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
