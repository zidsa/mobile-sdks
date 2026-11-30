// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_models_shipping_method.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CustomerModelsShippingMethod extends CustomerModelsShippingMethod {
  @override
  final String? code;
  @override
  final String? estimatedDeliveryTime;
  @override
  final bool? hadErrorsWhileFetchingWaybill;
  @override
  final String? icon;
  @override
  final int? id;
  @override
  final bool isSystemOption;
  @override
  final String name;
  @override
  final Tracking? tracking;
  @override
  final JsonObject? waybill;
  @override
  final String? waybillTrackingId;

  factory _$CustomerModelsShippingMethod([
    void Function(CustomerModelsShippingMethodBuilder)? updates,
  ]) => (CustomerModelsShippingMethodBuilder()..update(updates))._build();

  _$CustomerModelsShippingMethod._({
    this.code,
    this.estimatedDeliveryTime,
    this.hadErrorsWhileFetchingWaybill,
    this.icon,
    this.id,
    required this.isSystemOption,
    required this.name,
    this.tracking,
    this.waybill,
    this.waybillTrackingId,
  }) : super._();
  @override
  CustomerModelsShippingMethod rebuild(
    void Function(CustomerModelsShippingMethodBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  CustomerModelsShippingMethodBuilder toBuilder() =>
      CustomerModelsShippingMethodBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CustomerModelsShippingMethod &&
        code == other.code &&
        estimatedDeliveryTime == other.estimatedDeliveryTime &&
        hadErrorsWhileFetchingWaybill == other.hadErrorsWhileFetchingWaybill &&
        icon == other.icon &&
        id == other.id &&
        isSystemOption == other.isSystemOption &&
        name == other.name &&
        tracking == other.tracking &&
        waybill == other.waybill &&
        waybillTrackingId == other.waybillTrackingId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, estimatedDeliveryTime.hashCode);
    _$hash = $jc(_$hash, hadErrorsWhileFetchingWaybill.hashCode);
    _$hash = $jc(_$hash, icon.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, isSystemOption.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, tracking.hashCode);
    _$hash = $jc(_$hash, waybill.hashCode);
    _$hash = $jc(_$hash, waybillTrackingId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CustomerModelsShippingMethod')
          ..add('code', code)
          ..add('estimatedDeliveryTime', estimatedDeliveryTime)
          ..add('hadErrorsWhileFetchingWaybill', hadErrorsWhileFetchingWaybill)
          ..add('icon', icon)
          ..add('id', id)
          ..add('isSystemOption', isSystemOption)
          ..add('name', name)
          ..add('tracking', tracking)
          ..add('waybill', waybill)
          ..add('waybillTrackingId', waybillTrackingId))
        .toString();
  }
}

class CustomerModelsShippingMethodBuilder
    implements
        Builder<
          CustomerModelsShippingMethod,
          CustomerModelsShippingMethodBuilder
        > {
  _$CustomerModelsShippingMethod? _$v;

  String? _code;
  String? get code => _$this._code;
  set code(String? code) => _$this._code = code;

  String? _estimatedDeliveryTime;
  String? get estimatedDeliveryTime => _$this._estimatedDeliveryTime;
  set estimatedDeliveryTime(String? estimatedDeliveryTime) =>
      _$this._estimatedDeliveryTime = estimatedDeliveryTime;

  bool? _hadErrorsWhileFetchingWaybill;
  bool? get hadErrorsWhileFetchingWaybill =>
      _$this._hadErrorsWhileFetchingWaybill;
  set hadErrorsWhileFetchingWaybill(bool? hadErrorsWhileFetchingWaybill) =>
      _$this._hadErrorsWhileFetchingWaybill = hadErrorsWhileFetchingWaybill;

  String? _icon;
  String? get icon => _$this._icon;
  set icon(String? icon) => _$this._icon = icon;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  bool? _isSystemOption;
  bool? get isSystemOption => _$this._isSystemOption;
  set isSystemOption(bool? isSystemOption) =>
      _$this._isSystemOption = isSystemOption;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  TrackingBuilder? _tracking;
  TrackingBuilder get tracking => _$this._tracking ??= TrackingBuilder();
  set tracking(TrackingBuilder? tracking) => _$this._tracking = tracking;

  JsonObject? _waybill;
  JsonObject? get waybill => _$this._waybill;
  set waybill(JsonObject? waybill) => _$this._waybill = waybill;

  String? _waybillTrackingId;
  String? get waybillTrackingId => _$this._waybillTrackingId;
  set waybillTrackingId(String? waybillTrackingId) =>
      _$this._waybillTrackingId = waybillTrackingId;

  CustomerModelsShippingMethodBuilder() {
    CustomerModelsShippingMethod._defaults(this);
  }

  CustomerModelsShippingMethodBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _code = $v.code;
      _estimatedDeliveryTime = $v.estimatedDeliveryTime;
      _hadErrorsWhileFetchingWaybill = $v.hadErrorsWhileFetchingWaybill;
      _icon = $v.icon;
      _id = $v.id;
      _isSystemOption = $v.isSystemOption;
      _name = $v.name;
      _tracking = $v.tracking?.toBuilder();
      _waybill = $v.waybill;
      _waybillTrackingId = $v.waybillTrackingId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CustomerModelsShippingMethod other) {
    _$v = other as _$CustomerModelsShippingMethod;
  }

  @override
  void update(void Function(CustomerModelsShippingMethodBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CustomerModelsShippingMethod build() => _build();

  _$CustomerModelsShippingMethod _build() {
    _$CustomerModelsShippingMethod _$result;
    try {
      _$result =
          _$v ??
          _$CustomerModelsShippingMethod._(
            code: code,
            estimatedDeliveryTime: estimatedDeliveryTime,
            hadErrorsWhileFetchingWaybill: hadErrorsWhileFetchingWaybill,
            icon: icon,
            id: id,
            isSystemOption: BuiltValueNullFieldError.checkNotNull(
              isSystemOption,
              r'CustomerModelsShippingMethod',
              'isSystemOption',
            ),
            name: BuiltValueNullFieldError.checkNotNull(
              name,
              r'CustomerModelsShippingMethod',
              'name',
            ),
            tracking: _tracking?.build(),
            waybill: waybill,
            waybillTrackingId: waybillTrackingId,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'tracking';
        _tracking?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'CustomerModelsShippingMethod',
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
