// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'storefront_models_availability.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$StorefrontModelsAvailability extends StorefrontModelsAvailability {
  @override
  final bool closedNow;
  @override
  final JsonObject? closingTimeType;
  @override
  final JsonObject? closingType;
  @override
  final bool? isAvailableHoursVisible;
  @override
  final bool isStoreBrowsable;
  @override
  final bool? isStoreClosed;
  @override
  final bool? isTimeCounterDisplayed;
  @override
  final String? message;
  @override
  final bool? notifyCustomer;
  @override
  final DateTime? periodEndAt;
  @override
  final DateTime? periodStartAt;
  @override
  final BuiltMap<String, BuiltList<Window>>? recurringWindows;
  @override
  final Countdown? timeUntilClosure;
  @override
  final Countdown? timeUntilReopening;
  @override
  final String? timezone;
  @override
  final String? title;

  factory _$StorefrontModelsAvailability([
    void Function(StorefrontModelsAvailabilityBuilder)? updates,
  ]) => (StorefrontModelsAvailabilityBuilder()..update(updates))._build();

  _$StorefrontModelsAvailability._({
    required this.closedNow,
    this.closingTimeType,
    this.closingType,
    this.isAvailableHoursVisible,
    required this.isStoreBrowsable,
    this.isStoreClosed,
    this.isTimeCounterDisplayed,
    this.message,
    this.notifyCustomer,
    this.periodEndAt,
    this.periodStartAt,
    this.recurringWindows,
    this.timeUntilClosure,
    this.timeUntilReopening,
    this.timezone,
    this.title,
  }) : super._();
  @override
  StorefrontModelsAvailability rebuild(
    void Function(StorefrontModelsAvailabilityBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  StorefrontModelsAvailabilityBuilder toBuilder() =>
      StorefrontModelsAvailabilityBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is StorefrontModelsAvailability &&
        closedNow == other.closedNow &&
        closingTimeType == other.closingTimeType &&
        closingType == other.closingType &&
        isAvailableHoursVisible == other.isAvailableHoursVisible &&
        isStoreBrowsable == other.isStoreBrowsable &&
        isStoreClosed == other.isStoreClosed &&
        isTimeCounterDisplayed == other.isTimeCounterDisplayed &&
        message == other.message &&
        notifyCustomer == other.notifyCustomer &&
        periodEndAt == other.periodEndAt &&
        periodStartAt == other.periodStartAt &&
        recurringWindows == other.recurringWindows &&
        timeUntilClosure == other.timeUntilClosure &&
        timeUntilReopening == other.timeUntilReopening &&
        timezone == other.timezone &&
        title == other.title;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, closedNow.hashCode);
    _$hash = $jc(_$hash, closingTimeType.hashCode);
    _$hash = $jc(_$hash, closingType.hashCode);
    _$hash = $jc(_$hash, isAvailableHoursVisible.hashCode);
    _$hash = $jc(_$hash, isStoreBrowsable.hashCode);
    _$hash = $jc(_$hash, isStoreClosed.hashCode);
    _$hash = $jc(_$hash, isTimeCounterDisplayed.hashCode);
    _$hash = $jc(_$hash, message.hashCode);
    _$hash = $jc(_$hash, notifyCustomer.hashCode);
    _$hash = $jc(_$hash, periodEndAt.hashCode);
    _$hash = $jc(_$hash, periodStartAt.hashCode);
    _$hash = $jc(_$hash, recurringWindows.hashCode);
    _$hash = $jc(_$hash, timeUntilClosure.hashCode);
    _$hash = $jc(_$hash, timeUntilReopening.hashCode);
    _$hash = $jc(_$hash, timezone.hashCode);
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'StorefrontModelsAvailability')
          ..add('closedNow', closedNow)
          ..add('closingTimeType', closingTimeType)
          ..add('closingType', closingType)
          ..add('isAvailableHoursVisible', isAvailableHoursVisible)
          ..add('isStoreBrowsable', isStoreBrowsable)
          ..add('isStoreClosed', isStoreClosed)
          ..add('isTimeCounterDisplayed', isTimeCounterDisplayed)
          ..add('message', message)
          ..add('notifyCustomer', notifyCustomer)
          ..add('periodEndAt', periodEndAt)
          ..add('periodStartAt', periodStartAt)
          ..add('recurringWindows', recurringWindows)
          ..add('timeUntilClosure', timeUntilClosure)
          ..add('timeUntilReopening', timeUntilReopening)
          ..add('timezone', timezone)
          ..add('title', title))
        .toString();
  }
}

class StorefrontModelsAvailabilityBuilder
    implements
        Builder<
          StorefrontModelsAvailability,
          StorefrontModelsAvailabilityBuilder
        > {
  _$StorefrontModelsAvailability? _$v;

  bool? _closedNow;
  bool? get closedNow => _$this._closedNow;
  set closedNow(bool? closedNow) => _$this._closedNow = closedNow;

  JsonObject? _closingTimeType;
  JsonObject? get closingTimeType => _$this._closingTimeType;
  set closingTimeType(JsonObject? closingTimeType) =>
      _$this._closingTimeType = closingTimeType;

  JsonObject? _closingType;
  JsonObject? get closingType => _$this._closingType;
  set closingType(JsonObject? closingType) => _$this._closingType = closingType;

  bool? _isAvailableHoursVisible;
  bool? get isAvailableHoursVisible => _$this._isAvailableHoursVisible;
  set isAvailableHoursVisible(bool? isAvailableHoursVisible) =>
      _$this._isAvailableHoursVisible = isAvailableHoursVisible;

  bool? _isStoreBrowsable;
  bool? get isStoreBrowsable => _$this._isStoreBrowsable;
  set isStoreBrowsable(bool? isStoreBrowsable) =>
      _$this._isStoreBrowsable = isStoreBrowsable;

  bool? _isStoreClosed;
  bool? get isStoreClosed => _$this._isStoreClosed;
  set isStoreClosed(bool? isStoreClosed) =>
      _$this._isStoreClosed = isStoreClosed;

  bool? _isTimeCounterDisplayed;
  bool? get isTimeCounterDisplayed => _$this._isTimeCounterDisplayed;
  set isTimeCounterDisplayed(bool? isTimeCounterDisplayed) =>
      _$this._isTimeCounterDisplayed = isTimeCounterDisplayed;

  String? _message;
  String? get message => _$this._message;
  set message(String? message) => _$this._message = message;

  bool? _notifyCustomer;
  bool? get notifyCustomer => _$this._notifyCustomer;
  set notifyCustomer(bool? notifyCustomer) =>
      _$this._notifyCustomer = notifyCustomer;

  DateTime? _periodEndAt;
  DateTime? get periodEndAt => _$this._periodEndAt;
  set periodEndAt(DateTime? periodEndAt) => _$this._periodEndAt = periodEndAt;

  DateTime? _periodStartAt;
  DateTime? get periodStartAt => _$this._periodStartAt;
  set periodStartAt(DateTime? periodStartAt) =>
      _$this._periodStartAt = periodStartAt;

  MapBuilder<String, BuiltList<Window>>? _recurringWindows;
  MapBuilder<String, BuiltList<Window>> get recurringWindows =>
      _$this._recurringWindows ??= MapBuilder<String, BuiltList<Window>>();
  set recurringWindows(
    MapBuilder<String, BuiltList<Window>>? recurringWindows,
  ) => _$this._recurringWindows = recurringWindows;

  CountdownBuilder? _timeUntilClosure;
  CountdownBuilder get timeUntilClosure =>
      _$this._timeUntilClosure ??= CountdownBuilder();
  set timeUntilClosure(CountdownBuilder? timeUntilClosure) =>
      _$this._timeUntilClosure = timeUntilClosure;

  CountdownBuilder? _timeUntilReopening;
  CountdownBuilder get timeUntilReopening =>
      _$this._timeUntilReopening ??= CountdownBuilder();
  set timeUntilReopening(CountdownBuilder? timeUntilReopening) =>
      _$this._timeUntilReopening = timeUntilReopening;

  String? _timezone;
  String? get timezone => _$this._timezone;
  set timezone(String? timezone) => _$this._timezone = timezone;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  StorefrontModelsAvailabilityBuilder() {
    StorefrontModelsAvailability._defaults(this);
  }

  StorefrontModelsAvailabilityBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _closedNow = $v.closedNow;
      _closingTimeType = $v.closingTimeType;
      _closingType = $v.closingType;
      _isAvailableHoursVisible = $v.isAvailableHoursVisible;
      _isStoreBrowsable = $v.isStoreBrowsable;
      _isStoreClosed = $v.isStoreClosed;
      _isTimeCounterDisplayed = $v.isTimeCounterDisplayed;
      _message = $v.message;
      _notifyCustomer = $v.notifyCustomer;
      _periodEndAt = $v.periodEndAt;
      _periodStartAt = $v.periodStartAt;
      _recurringWindows = $v.recurringWindows?.toBuilder();
      _timeUntilClosure = $v.timeUntilClosure?.toBuilder();
      _timeUntilReopening = $v.timeUntilReopening?.toBuilder();
      _timezone = $v.timezone;
      _title = $v.title;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(StorefrontModelsAvailability other) {
    _$v = other as _$StorefrontModelsAvailability;
  }

  @override
  void update(void Function(StorefrontModelsAvailabilityBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  StorefrontModelsAvailability build() => _build();

  _$StorefrontModelsAvailability _build() {
    _$StorefrontModelsAvailability _$result;
    try {
      _$result =
          _$v ??
          _$StorefrontModelsAvailability._(
            closedNow: BuiltValueNullFieldError.checkNotNull(
              closedNow,
              r'StorefrontModelsAvailability',
              'closedNow',
            ),
            closingTimeType: closingTimeType,
            closingType: closingType,
            isAvailableHoursVisible: isAvailableHoursVisible,
            isStoreBrowsable: BuiltValueNullFieldError.checkNotNull(
              isStoreBrowsable,
              r'StorefrontModelsAvailability',
              'isStoreBrowsable',
            ),
            isStoreClosed: isStoreClosed,
            isTimeCounterDisplayed: isTimeCounterDisplayed,
            message: message,
            notifyCustomer: notifyCustomer,
            periodEndAt: periodEndAt,
            periodStartAt: periodStartAt,
            recurringWindows: _recurringWindows?.build(),
            timeUntilClosure: _timeUntilClosure?.build(),
            timeUntilReopening: _timeUntilReopening?.build(),
            timezone: timezone,
            title: title,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'recurringWindows';
        _recurringWindows?.build();
        _$failedField = 'timeUntilClosure';
        _timeUntilClosure?.build();
        _$failedField = 'timeUntilReopening';
        _timeUntilReopening?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'StorefrontModelsAvailability',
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
