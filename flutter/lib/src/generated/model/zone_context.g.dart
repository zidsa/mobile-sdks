// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'zone_context.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ZoneContextCoverageStateEnum _$zoneContextCoverageStateEnum_inCoverage =
    const ZoneContextCoverageStateEnum._('inCoverage');
const ZoneContextCoverageStateEnum
_$zoneContextCoverageStateEnum_outOfCoverage =
    const ZoneContextCoverageStateEnum._('outOfCoverage');
const ZoneContextCoverageStateEnum
_$zoneContextCoverageStateEnum_resolutionFailed =
    const ZoneContextCoverageStateEnum._('resolutionFailed');

ZoneContextCoverageStateEnum _$zoneContextCoverageStateEnumValueOf(
  String name,
) {
  switch (name) {
    case 'inCoverage':
      return _$zoneContextCoverageStateEnum_inCoverage;
    case 'outOfCoverage':
      return _$zoneContextCoverageStateEnum_outOfCoverage;
    case 'resolutionFailed':
      return _$zoneContextCoverageStateEnum_resolutionFailed;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ZoneContextCoverageStateEnum>
_$zoneContextCoverageStateEnumValues =
    BuiltSet<ZoneContextCoverageStateEnum>(const <ZoneContextCoverageStateEnum>[
      _$zoneContextCoverageStateEnum_inCoverage,
      _$zoneContextCoverageStateEnum_outOfCoverage,
      _$zoneContextCoverageStateEnum_resolutionFailed,
    ]);

Serializer<ZoneContextCoverageStateEnum>
_$zoneContextCoverageStateEnumSerializer =
    _$ZoneContextCoverageStateEnumSerializer();

class _$ZoneContextCoverageStateEnumSerializer
    implements PrimitiveSerializer<ZoneContextCoverageStateEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'inCoverage': 'in_coverage',
    'outOfCoverage': 'out_of_coverage',
    'resolutionFailed': 'resolution_failed',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'in_coverage': 'inCoverage',
    'out_of_coverage': 'outOfCoverage',
    'resolution_failed': 'resolutionFailed',
  };

  @override
  final Iterable<Type> types = const <Type>[ZoneContextCoverageStateEnum];
  @override
  final String wireName = 'ZoneContextCoverageStateEnum';

  @override
  Object serialize(
    Serializers serializers,
    ZoneContextCoverageStateEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  ZoneContextCoverageStateEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => ZoneContextCoverageStateEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$ZoneContext extends ZoneContext {
  @override
  final ZoneContextCoverageStateEnum coverageState;
  @override
  final BuiltList<String>? locationIds;
  @override
  final BuiltList<String>? pickupOnlyLocationIds;
  @override
  final BuiltList<String>? quickDeliveryLocationIds;

  factory _$ZoneContext([void Function(ZoneContextBuilder)? updates]) =>
      (ZoneContextBuilder()..update(updates))._build();

  _$ZoneContext._({
    required this.coverageState,
    this.locationIds,
    this.pickupOnlyLocationIds,
    this.quickDeliveryLocationIds,
  }) : super._();
  @override
  ZoneContext rebuild(void Function(ZoneContextBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ZoneContextBuilder toBuilder() => ZoneContextBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ZoneContext &&
        coverageState == other.coverageState &&
        locationIds == other.locationIds &&
        pickupOnlyLocationIds == other.pickupOnlyLocationIds &&
        quickDeliveryLocationIds == other.quickDeliveryLocationIds;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, coverageState.hashCode);
    _$hash = $jc(_$hash, locationIds.hashCode);
    _$hash = $jc(_$hash, pickupOnlyLocationIds.hashCode);
    _$hash = $jc(_$hash, quickDeliveryLocationIds.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ZoneContext')
          ..add('coverageState', coverageState)
          ..add('locationIds', locationIds)
          ..add('pickupOnlyLocationIds', pickupOnlyLocationIds)
          ..add('quickDeliveryLocationIds', quickDeliveryLocationIds))
        .toString();
  }
}

class ZoneContextBuilder implements Builder<ZoneContext, ZoneContextBuilder> {
  _$ZoneContext? _$v;

  ZoneContextCoverageStateEnum? _coverageState;
  ZoneContextCoverageStateEnum? get coverageState => _$this._coverageState;
  set coverageState(ZoneContextCoverageStateEnum? coverageState) =>
      _$this._coverageState = coverageState;

  ListBuilder<String>? _locationIds;
  ListBuilder<String> get locationIds =>
      _$this._locationIds ??= ListBuilder<String>();
  set locationIds(ListBuilder<String>? locationIds) =>
      _$this._locationIds = locationIds;

  ListBuilder<String>? _pickupOnlyLocationIds;
  ListBuilder<String> get pickupOnlyLocationIds =>
      _$this._pickupOnlyLocationIds ??= ListBuilder<String>();
  set pickupOnlyLocationIds(ListBuilder<String>? pickupOnlyLocationIds) =>
      _$this._pickupOnlyLocationIds = pickupOnlyLocationIds;

  ListBuilder<String>? _quickDeliveryLocationIds;
  ListBuilder<String> get quickDeliveryLocationIds =>
      _$this._quickDeliveryLocationIds ??= ListBuilder<String>();
  set quickDeliveryLocationIds(ListBuilder<String>? quickDeliveryLocationIds) =>
      _$this._quickDeliveryLocationIds = quickDeliveryLocationIds;

  ZoneContextBuilder() {
    ZoneContext._defaults(this);
  }

  ZoneContextBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _coverageState = $v.coverageState;
      _locationIds = $v.locationIds?.toBuilder();
      _pickupOnlyLocationIds = $v.pickupOnlyLocationIds?.toBuilder();
      _quickDeliveryLocationIds = $v.quickDeliveryLocationIds?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ZoneContext other) {
    _$v = other as _$ZoneContext;
  }

  @override
  void update(void Function(ZoneContextBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ZoneContext build() => _build();

  _$ZoneContext _build() {
    _$ZoneContext _$result;
    try {
      _$result =
          _$v ??
          _$ZoneContext._(
            coverageState: BuiltValueNullFieldError.checkNotNull(
              coverageState,
              r'ZoneContext',
              'coverageState',
            ),
            locationIds: _locationIds?.build(),
            pickupOnlyLocationIds: _pickupOnlyLocationIds?.build(),
            quickDeliveryLocationIds: _quickDeliveryLocationIds?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'locationIds';
        _locationIds?.build();
        _$failedField = 'pickupOnlyLocationIds';
        _pickupOnlyLocationIds?.build();
        _$failedField = 'quickDeliveryLocationIds';
        _quickDeliveryLocationIds?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ZoneContext',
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
