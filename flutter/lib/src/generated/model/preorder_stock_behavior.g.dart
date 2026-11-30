// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'preorder_stock_behavior.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const PreorderStockBehavior _$IN_STOCK_ONLY = const PreorderStockBehavior._(
  'IN_STOCK_ONLY',
);
const PreorderStockBehavior _$OUT_OF_STOCK_ONLY = const PreorderStockBehavior._(
  'OUT_OF_STOCK_ONLY',
);

PreorderStockBehavior _$valueOf(String name) {
  switch (name) {
    case 'IN_STOCK_ONLY':
      return _$IN_STOCK_ONLY;
    case 'OUT_OF_STOCK_ONLY':
      return _$OUT_OF_STOCK_ONLY;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<PreorderStockBehavior> _$values =
    BuiltSet<PreorderStockBehavior>(const <PreorderStockBehavior>[
      _$IN_STOCK_ONLY,
      _$OUT_OF_STOCK_ONLY,
    ]);

class _$PreorderStockBehaviorMeta {
  const _$PreorderStockBehaviorMeta();
  PreorderStockBehavior get IN_STOCK_ONLY => _$IN_STOCK_ONLY;
  PreorderStockBehavior get OUT_OF_STOCK_ONLY => _$OUT_OF_STOCK_ONLY;
  PreorderStockBehavior valueOf(String name) => _$valueOf(name);
  BuiltSet<PreorderStockBehavior> get values => _$values;
}

mixin _$PreorderStockBehaviorMixin {
  // ignore: non_constant_identifier_names
  _$PreorderStockBehaviorMeta get PreorderStockBehavior =>
      const _$PreorderStockBehaviorMeta();
}

Serializer<PreorderStockBehavior> _$preorderStockBehaviorSerializer =
    _$PreorderStockBehaviorSerializer();

class _$PreorderStockBehaviorSerializer
    implements PrimitiveSerializer<PreorderStockBehavior> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'IN_STOCK_ONLY': 'IN_STOCK_ONLY',
    'OUT_OF_STOCK_ONLY': 'OUT_OF_STOCK_ONLY',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'IN_STOCK_ONLY': 'IN_STOCK_ONLY',
    'OUT_OF_STOCK_ONLY': 'OUT_OF_STOCK_ONLY',
  };

  @override
  final Iterable<Type> types = const <Type>[PreorderStockBehavior];
  @override
  final String wireName = 'PreorderStockBehavior';

  @override
  Object serialize(
    Serializers serializers,
    PreorderStockBehavior object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  PreorderStockBehavior deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => PreorderStockBehavior.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
