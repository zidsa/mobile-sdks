// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'input_correlation.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const InputCorrelationMatchEnum _$inputCorrelationMatchEnum_exact =
    const InputCorrelationMatchEnum._('exact');
const InputCorrelationMatchEnum _$inputCorrelationMatchEnum_featured =
    const InputCorrelationMatchEnum._('featured');

InputCorrelationMatchEnum _$inputCorrelationMatchEnumValueOf(String name) {
  switch (name) {
    case 'exact':
      return _$inputCorrelationMatchEnum_exact;
    case 'featured':
      return _$inputCorrelationMatchEnum_featured;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<InputCorrelationMatchEnum> _$inputCorrelationMatchEnumValues =
    BuiltSet<InputCorrelationMatchEnum>(const <InputCorrelationMatchEnum>[
      _$inputCorrelationMatchEnum_exact,
      _$inputCorrelationMatchEnum_featured,
    ]);

Serializer<InputCorrelationMatchEnum> _$inputCorrelationMatchEnumSerializer =
    _$InputCorrelationMatchEnumSerializer();

class _$InputCorrelationMatchEnumSerializer
    implements PrimitiveSerializer<InputCorrelationMatchEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'exact': 'exact',
    'featured': 'featured',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'exact': 'exact',
    'featured': 'featured',
  };

  @override
  final Iterable<Type> types = const <Type>[InputCorrelationMatchEnum];
  @override
  final String wireName = 'InputCorrelationMatchEnum';

  @override
  Object serialize(
    Serializers serializers,
    InputCorrelationMatchEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  InputCorrelationMatchEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => InputCorrelationMatchEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$InputCorrelation extends InputCorrelation {
  @override
  final String id;
  @override
  final InputCorrelationMatchEnum match;

  factory _$InputCorrelation([
    void Function(InputCorrelationBuilder)? updates,
  ]) => (InputCorrelationBuilder()..update(updates))._build();

  _$InputCorrelation._({required this.id, required this.match}) : super._();
  @override
  InputCorrelation rebuild(void Function(InputCorrelationBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  InputCorrelationBuilder toBuilder() =>
      InputCorrelationBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is InputCorrelation && id == other.id && match == other.match;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, match.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'InputCorrelation')
          ..add('id', id)
          ..add('match', match))
        .toString();
  }
}

class InputCorrelationBuilder
    implements Builder<InputCorrelation, InputCorrelationBuilder> {
  _$InputCorrelation? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  InputCorrelationMatchEnum? _match;
  InputCorrelationMatchEnum? get match => _$this._match;
  set match(InputCorrelationMatchEnum? match) => _$this._match = match;

  InputCorrelationBuilder() {
    InputCorrelation._defaults(this);
  }

  InputCorrelationBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _match = $v.match;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(InputCorrelation other) {
    _$v = other as _$InputCorrelation;
  }

  @override
  void update(void Function(InputCorrelationBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  InputCorrelation build() => _build();

  _$InputCorrelation _build() {
    final _$result =
        _$v ??
        _$InputCorrelation._(
          id: BuiltValueNullFieldError.checkNotNull(
            id,
            r'InputCorrelation',
            'id',
          ),
          match: BuiltValueNullFieldError.checkNotNull(
            match,
            r'InputCorrelation',
            'match',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
