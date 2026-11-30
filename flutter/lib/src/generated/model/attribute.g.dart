// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attribute.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Attribute extends Attribute {
  @override
  final BuiltList<String> choices;
  @override
  final BuiltMap<String, ChoiceMetadata>? choicesMetadata;
  @override
  final String id;
  @override
  final String name;
  @override
  final String slug;

  factory _$Attribute([void Function(AttributeBuilder)? updates]) =>
      (AttributeBuilder()..update(updates))._build();

  _$Attribute._({
    required this.choices,
    this.choicesMetadata,
    required this.id,
    required this.name,
    required this.slug,
  }) : super._();
  @override
  Attribute rebuild(void Function(AttributeBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AttributeBuilder toBuilder() => AttributeBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Attribute &&
        choices == other.choices &&
        choicesMetadata == other.choicesMetadata &&
        id == other.id &&
        name == other.name &&
        slug == other.slug;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, choices.hashCode);
    _$hash = $jc(_$hash, choicesMetadata.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, slug.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Attribute')
          ..add('choices', choices)
          ..add('choicesMetadata', choicesMetadata)
          ..add('id', id)
          ..add('name', name)
          ..add('slug', slug))
        .toString();
  }
}

class AttributeBuilder implements Builder<Attribute, AttributeBuilder> {
  _$Attribute? _$v;

  ListBuilder<String>? _choices;
  ListBuilder<String> get choices => _$this._choices ??= ListBuilder<String>();
  set choices(ListBuilder<String>? choices) => _$this._choices = choices;

  MapBuilder<String, ChoiceMetadata>? _choicesMetadata;
  MapBuilder<String, ChoiceMetadata> get choicesMetadata =>
      _$this._choicesMetadata ??= MapBuilder<String, ChoiceMetadata>();
  set choicesMetadata(MapBuilder<String, ChoiceMetadata>? choicesMetadata) =>
      _$this._choicesMetadata = choicesMetadata;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _slug;
  String? get slug => _$this._slug;
  set slug(String? slug) => _$this._slug = slug;

  AttributeBuilder() {
    Attribute._defaults(this);
  }

  AttributeBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _choices = $v.choices.toBuilder();
      _choicesMetadata = $v.choicesMetadata?.toBuilder();
      _id = $v.id;
      _name = $v.name;
      _slug = $v.slug;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Attribute other) {
    _$v = other as _$Attribute;
  }

  @override
  void update(void Function(AttributeBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Attribute build() => _build();

  _$Attribute _build() {
    _$Attribute _$result;
    try {
      _$result =
          _$v ??
          _$Attribute._(
            choices: choices.build(),
            choicesMetadata: _choicesMetadata?.build(),
            id: BuiltValueNullFieldError.checkNotNull(id, r'Attribute', 'id'),
            name: BuiltValueNullFieldError.checkNotNull(
              name,
              r'Attribute',
              'name',
            ),
            slug: BuiltValueNullFieldError.checkNotNull(
              slug,
              r'Attribute',
              'slug',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'choices';
        choices.build();
        _$failedField = 'choicesMetadata';
        _choicesMetadata?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'Attribute',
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
