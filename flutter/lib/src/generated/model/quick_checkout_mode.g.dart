// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quick_checkout_mode.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const QuickCheckoutMode _$buyNow = const QuickCheckoutMode._('buyNow');
const QuickCheckoutMode _$existingCart = const QuickCheckoutMode._(
  'existingCart',
);

QuickCheckoutMode _$valueOf(String name) {
  switch (name) {
    case 'buyNow':
      return _$buyNow;
    case 'existingCart':
      return _$existingCart;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<QuickCheckoutMode> _$values = BuiltSet<QuickCheckoutMode>(
  const <QuickCheckoutMode>[_$buyNow, _$existingCart],
);

class _$QuickCheckoutModeMeta {
  const _$QuickCheckoutModeMeta();
  QuickCheckoutMode get buyNow => _$buyNow;
  QuickCheckoutMode get existingCart => _$existingCart;
  QuickCheckoutMode valueOf(String name) => _$valueOf(name);
  BuiltSet<QuickCheckoutMode> get values => _$values;
}

mixin _$QuickCheckoutModeMixin {
  // ignore: non_constant_identifier_names
  _$QuickCheckoutModeMeta get QuickCheckoutMode =>
      const _$QuickCheckoutModeMeta();
}

Serializer<QuickCheckoutMode> _$quickCheckoutModeSerializer =
    _$QuickCheckoutModeSerializer();

class _$QuickCheckoutModeSerializer
    implements PrimitiveSerializer<QuickCheckoutMode> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'buyNow': 'buy_now',
    'existingCart': 'existing_cart',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'buy_now': 'buyNow',
    'existing_cart': 'existingCart',
  };

  @override
  final Iterable<Type> types = const <Type>[QuickCheckoutMode];
  @override
  final String wireName = 'QuickCheckoutMode';

  @override
  Object serialize(
    Serializers serializers,
    QuickCheckoutMode object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  QuickCheckoutMode deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => QuickCheckoutMode.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
