// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'custom_option_field_choice.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CustomOptionFieldChoice extends CustomOptionFieldChoice {
  @override
  final String? formattedPrice;
  @override
  final String id;
  @override
  final String? imageUrl;
  @override
  final String name;
  @override
  final num? price;

  factory _$CustomOptionFieldChoice([
    void Function(CustomOptionFieldChoiceBuilder)? updates,
  ]) => (CustomOptionFieldChoiceBuilder()..update(updates))._build();

  _$CustomOptionFieldChoice._({
    this.formattedPrice,
    required this.id,
    this.imageUrl,
    required this.name,
    this.price,
  }) : super._();
  @override
  CustomOptionFieldChoice rebuild(
    void Function(CustomOptionFieldChoiceBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  CustomOptionFieldChoiceBuilder toBuilder() =>
      CustomOptionFieldChoiceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CustomOptionFieldChoice &&
        formattedPrice == other.formattedPrice &&
        id == other.id &&
        imageUrl == other.imageUrl &&
        name == other.name &&
        price == other.price;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, formattedPrice.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, imageUrl.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, price.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CustomOptionFieldChoice')
          ..add('formattedPrice', formattedPrice)
          ..add('id', id)
          ..add('imageUrl', imageUrl)
          ..add('name', name)
          ..add('price', price))
        .toString();
  }
}

class CustomOptionFieldChoiceBuilder
    implements
        Builder<CustomOptionFieldChoice, CustomOptionFieldChoiceBuilder> {
  _$CustomOptionFieldChoice? _$v;

  String? _formattedPrice;
  String? get formattedPrice => _$this._formattedPrice;
  set formattedPrice(String? formattedPrice) =>
      _$this._formattedPrice = formattedPrice;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _imageUrl;
  String? get imageUrl => _$this._imageUrl;
  set imageUrl(String? imageUrl) => _$this._imageUrl = imageUrl;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  num? _price;
  num? get price => _$this._price;
  set price(num? price) => _$this._price = price;

  CustomOptionFieldChoiceBuilder() {
    CustomOptionFieldChoice._defaults(this);
  }

  CustomOptionFieldChoiceBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _formattedPrice = $v.formattedPrice;
      _id = $v.id;
      _imageUrl = $v.imageUrl;
      _name = $v.name;
      _price = $v.price;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CustomOptionFieldChoice other) {
    _$v = other as _$CustomOptionFieldChoice;
  }

  @override
  void update(void Function(CustomOptionFieldChoiceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CustomOptionFieldChoice build() => _build();

  _$CustomOptionFieldChoice _build() {
    final _$result =
        _$v ??
        _$CustomOptionFieldChoice._(
          formattedPrice: formattedPrice,
          id: BuiltValueNullFieldError.checkNotNull(
            id,
            r'CustomOptionFieldChoice',
            'id',
          ),
          imageUrl: imageUrl,
          name: BuiltValueNullFieldError.checkNotNull(
            name,
            r'CustomOptionFieldChoice',
            'name',
          ),
          price: price,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
