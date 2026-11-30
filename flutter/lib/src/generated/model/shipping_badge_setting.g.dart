// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shipping_badge_setting.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ShippingBadgeSettingBadgeTypeEnum
_$shippingBadgeSettingBadgeTypeEnum_quickDelivery =
    const ShippingBadgeSettingBadgeTypeEnum._('quickDelivery');
const ShippingBadgeSettingBadgeTypeEnum
_$shippingBadgeSettingBadgeTypeEnum_pickup =
    const ShippingBadgeSettingBadgeTypeEnum._('pickup');

ShippingBadgeSettingBadgeTypeEnum _$shippingBadgeSettingBadgeTypeEnumValueOf(
  String name,
) {
  switch (name) {
    case 'quickDelivery':
      return _$shippingBadgeSettingBadgeTypeEnum_quickDelivery;
    case 'pickup':
      return _$shippingBadgeSettingBadgeTypeEnum_pickup;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ShippingBadgeSettingBadgeTypeEnum>
_$shippingBadgeSettingBadgeTypeEnumValues =
    BuiltSet<ShippingBadgeSettingBadgeTypeEnum>(
      const <ShippingBadgeSettingBadgeTypeEnum>[
        _$shippingBadgeSettingBadgeTypeEnum_quickDelivery,
        _$shippingBadgeSettingBadgeTypeEnum_pickup,
      ],
    );

Serializer<ShippingBadgeSettingBadgeTypeEnum>
_$shippingBadgeSettingBadgeTypeEnumSerializer =
    _$ShippingBadgeSettingBadgeTypeEnumSerializer();

class _$ShippingBadgeSettingBadgeTypeEnumSerializer
    implements PrimitiveSerializer<ShippingBadgeSettingBadgeTypeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'quickDelivery': 'quick_delivery',
    'pickup': 'pickup',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'quick_delivery': 'quickDelivery',
    'pickup': 'pickup',
  };

  @override
  final Iterable<Type> types = const <Type>[ShippingBadgeSettingBadgeTypeEnum];
  @override
  final String wireName = 'ShippingBadgeSettingBadgeTypeEnum';

  @override
  Object serialize(
    Serializers serializers,
    ShippingBadgeSettingBadgeTypeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  ShippingBadgeSettingBadgeTypeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => ShippingBadgeSettingBadgeTypeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$ShippingBadgeSetting extends ShippingBadgeSetting {
  @override
  final ShippingBadgeSettingBadgeTypeEnum badgeType;
  @override
  final String? description;
  @override
  final bool? isEnabled;
  @override
  final String? text;

  factory _$ShippingBadgeSetting([
    void Function(ShippingBadgeSettingBuilder)? updates,
  ]) => (ShippingBadgeSettingBuilder()..update(updates))._build();

  _$ShippingBadgeSetting._({
    required this.badgeType,
    this.description,
    this.isEnabled,
    this.text,
  }) : super._();
  @override
  ShippingBadgeSetting rebuild(
    void Function(ShippingBadgeSettingBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ShippingBadgeSettingBuilder toBuilder() =>
      ShippingBadgeSettingBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ShippingBadgeSetting &&
        badgeType == other.badgeType &&
        description == other.description &&
        isEnabled == other.isEnabled &&
        text == other.text;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, badgeType.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, isEnabled.hashCode);
    _$hash = $jc(_$hash, text.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ShippingBadgeSetting')
          ..add('badgeType', badgeType)
          ..add('description', description)
          ..add('isEnabled', isEnabled)
          ..add('text', text))
        .toString();
  }
}

class ShippingBadgeSettingBuilder
    implements Builder<ShippingBadgeSetting, ShippingBadgeSettingBuilder> {
  _$ShippingBadgeSetting? _$v;

  ShippingBadgeSettingBadgeTypeEnum? _badgeType;
  ShippingBadgeSettingBadgeTypeEnum? get badgeType => _$this._badgeType;
  set badgeType(ShippingBadgeSettingBadgeTypeEnum? badgeType) =>
      _$this._badgeType = badgeType;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  bool? _isEnabled;
  bool? get isEnabled => _$this._isEnabled;
  set isEnabled(bool? isEnabled) => _$this._isEnabled = isEnabled;

  String? _text;
  String? get text => _$this._text;
  set text(String? text) => _$this._text = text;

  ShippingBadgeSettingBuilder() {
    ShippingBadgeSetting._defaults(this);
  }

  ShippingBadgeSettingBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _badgeType = $v.badgeType;
      _description = $v.description;
      _isEnabled = $v.isEnabled;
      _text = $v.text;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ShippingBadgeSetting other) {
    _$v = other as _$ShippingBadgeSetting;
  }

  @override
  void update(void Function(ShippingBadgeSettingBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ShippingBadgeSetting build() => _build();

  _$ShippingBadgeSetting _build() {
    final _$result =
        _$v ??
        _$ShippingBadgeSetting._(
          badgeType: BuiltValueNullFieldError.checkNotNull(
            badgeType,
            r'ShippingBadgeSetting',
            'badgeType',
          ),
          description: description,
          isEnabled: isEnabled,
          text: text,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
