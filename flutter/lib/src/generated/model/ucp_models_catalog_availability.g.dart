// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ucp_models_catalog_availability.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const UcpModelsCatalogAvailabilityStatusEnum
_$ucpModelsCatalogAvailabilityStatusEnum_inStock =
    const UcpModelsCatalogAvailabilityStatusEnum._('inStock');
const UcpModelsCatalogAvailabilityStatusEnum
_$ucpModelsCatalogAvailabilityStatusEnum_outOfStock =
    const UcpModelsCatalogAvailabilityStatusEnum._('outOfStock');

UcpModelsCatalogAvailabilityStatusEnum
_$ucpModelsCatalogAvailabilityStatusEnumValueOf(String name) {
  switch (name) {
    case 'inStock':
      return _$ucpModelsCatalogAvailabilityStatusEnum_inStock;
    case 'outOfStock':
      return _$ucpModelsCatalogAvailabilityStatusEnum_outOfStock;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<UcpModelsCatalogAvailabilityStatusEnum>
_$ucpModelsCatalogAvailabilityStatusEnumValues =
    BuiltSet<UcpModelsCatalogAvailabilityStatusEnum>(
      const <UcpModelsCatalogAvailabilityStatusEnum>[
        _$ucpModelsCatalogAvailabilityStatusEnum_inStock,
        _$ucpModelsCatalogAvailabilityStatusEnum_outOfStock,
      ],
    );

Serializer<UcpModelsCatalogAvailabilityStatusEnum>
_$ucpModelsCatalogAvailabilityStatusEnumSerializer =
    _$UcpModelsCatalogAvailabilityStatusEnumSerializer();

class _$UcpModelsCatalogAvailabilityStatusEnumSerializer
    implements PrimitiveSerializer<UcpModelsCatalogAvailabilityStatusEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'inStock': 'in_stock',
    'outOfStock': 'out_of_stock',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'in_stock': 'inStock',
    'out_of_stock': 'outOfStock',
  };

  @override
  final Iterable<Type> types = const <Type>[
    UcpModelsCatalogAvailabilityStatusEnum,
  ];
  @override
  final String wireName = 'UcpModelsCatalogAvailabilityStatusEnum';

  @override
  Object serialize(
    Serializers serializers,
    UcpModelsCatalogAvailabilityStatusEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  UcpModelsCatalogAvailabilityStatusEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => UcpModelsCatalogAvailabilityStatusEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$UcpModelsCatalogAvailability extends UcpModelsCatalogAvailability {
  @override
  final bool available;
  @override
  final UcpModelsCatalogAvailabilityStatusEnum status;

  factory _$UcpModelsCatalogAvailability([
    void Function(UcpModelsCatalogAvailabilityBuilder)? updates,
  ]) => (UcpModelsCatalogAvailabilityBuilder()..update(updates))._build();

  _$UcpModelsCatalogAvailability._({
    required this.available,
    required this.status,
  }) : super._();
  @override
  UcpModelsCatalogAvailability rebuild(
    void Function(UcpModelsCatalogAvailabilityBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  UcpModelsCatalogAvailabilityBuilder toBuilder() =>
      UcpModelsCatalogAvailabilityBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UcpModelsCatalogAvailability &&
        available == other.available &&
        status == other.status;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, available.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'UcpModelsCatalogAvailability')
          ..add('available', available)
          ..add('status', status))
        .toString();
  }
}

class UcpModelsCatalogAvailabilityBuilder
    implements
        Builder<
          UcpModelsCatalogAvailability,
          UcpModelsCatalogAvailabilityBuilder
        > {
  _$UcpModelsCatalogAvailability? _$v;

  bool? _available;
  bool? get available => _$this._available;
  set available(bool? available) => _$this._available = available;

  UcpModelsCatalogAvailabilityStatusEnum? _status;
  UcpModelsCatalogAvailabilityStatusEnum? get status => _$this._status;
  set status(UcpModelsCatalogAvailabilityStatusEnum? status) =>
      _$this._status = status;

  UcpModelsCatalogAvailabilityBuilder() {
    UcpModelsCatalogAvailability._defaults(this);
  }

  UcpModelsCatalogAvailabilityBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _available = $v.available;
      _status = $v.status;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UcpModelsCatalogAvailability other) {
    _$v = other as _$UcpModelsCatalogAvailability;
  }

  @override
  void update(void Function(UcpModelsCatalogAvailabilityBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UcpModelsCatalogAvailability build() => _build();

  _$UcpModelsCatalogAvailability _build() {
    final _$result =
        _$v ??
        _$UcpModelsCatalogAvailability._(
          available: BuiltValueNullFieldError.checkNotNull(
            available,
            r'UcpModelsCatalogAvailability',
            'available',
          ),
          status: BuiltValueNullFieldError.checkNotNull(
            status,
            r'UcpModelsCatalogAvailability',
            'status',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
