// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'purchase_event_outcome_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const PurchaseEventOutcomeRequestOutcomeEnum
_$purchaseEventOutcomeRequestOutcomeEnum_invoked =
    const PurchaseEventOutcomeRequestOutcomeEnum._('invoked');
const PurchaseEventOutcomeRequestOutcomeEnum
_$purchaseEventOutcomeRequestOutcomeEnum_failed =
    const PurchaseEventOutcomeRequestOutcomeEnum._('failed');
const PurchaseEventOutcomeRequestOutcomeEnum
_$purchaseEventOutcomeRequestOutcomeEnum_skipped =
    const PurchaseEventOutcomeRequestOutcomeEnum._('skipped');
const PurchaseEventOutcomeRequestOutcomeEnum
_$purchaseEventOutcomeRequestOutcomeEnum_invalid =
    const PurchaseEventOutcomeRequestOutcomeEnum._('invalid');
const PurchaseEventOutcomeRequestOutcomeEnum
_$purchaseEventOutcomeRequestOutcomeEnum_notReady =
    const PurchaseEventOutcomeRequestOutcomeEnum._('notReady');
const PurchaseEventOutcomeRequestOutcomeEnum
_$purchaseEventOutcomeRequestOutcomeEnum_fetchFailed =
    const PurchaseEventOutcomeRequestOutcomeEnum._('fetchFailed');
const PurchaseEventOutcomeRequestOutcomeEnum
_$purchaseEventOutcomeRequestOutcomeEnum_leftBeforeFetch =
    const PurchaseEventOutcomeRequestOutcomeEnum._('leftBeforeFetch');

PurchaseEventOutcomeRequestOutcomeEnum
_$purchaseEventOutcomeRequestOutcomeEnumValueOf(String name) {
  switch (name) {
    case 'invoked':
      return _$purchaseEventOutcomeRequestOutcomeEnum_invoked;
    case 'failed':
      return _$purchaseEventOutcomeRequestOutcomeEnum_failed;
    case 'skipped':
      return _$purchaseEventOutcomeRequestOutcomeEnum_skipped;
    case 'invalid':
      return _$purchaseEventOutcomeRequestOutcomeEnum_invalid;
    case 'notReady':
      return _$purchaseEventOutcomeRequestOutcomeEnum_notReady;
    case 'fetchFailed':
      return _$purchaseEventOutcomeRequestOutcomeEnum_fetchFailed;
    case 'leftBeforeFetch':
      return _$purchaseEventOutcomeRequestOutcomeEnum_leftBeforeFetch;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<PurchaseEventOutcomeRequestOutcomeEnum>
_$purchaseEventOutcomeRequestOutcomeEnumValues =
    BuiltSet<PurchaseEventOutcomeRequestOutcomeEnum>(
      const <PurchaseEventOutcomeRequestOutcomeEnum>[
        _$purchaseEventOutcomeRequestOutcomeEnum_invoked,
        _$purchaseEventOutcomeRequestOutcomeEnum_failed,
        _$purchaseEventOutcomeRequestOutcomeEnum_skipped,
        _$purchaseEventOutcomeRequestOutcomeEnum_invalid,
        _$purchaseEventOutcomeRequestOutcomeEnum_notReady,
        _$purchaseEventOutcomeRequestOutcomeEnum_fetchFailed,
        _$purchaseEventOutcomeRequestOutcomeEnum_leftBeforeFetch,
      ],
    );

Serializer<PurchaseEventOutcomeRequestOutcomeEnum>
_$purchaseEventOutcomeRequestOutcomeEnumSerializer =
    _$PurchaseEventOutcomeRequestOutcomeEnumSerializer();

class _$PurchaseEventOutcomeRequestOutcomeEnumSerializer
    implements PrimitiveSerializer<PurchaseEventOutcomeRequestOutcomeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'invoked': 'invoked',
    'failed': 'failed',
    'skipped': 'skipped',
    'invalid': 'invalid',
    'notReady': 'not_ready',
    'fetchFailed': 'fetch_failed',
    'leftBeforeFetch': 'left_before_fetch',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'invoked': 'invoked',
    'failed': 'failed',
    'skipped': 'skipped',
    'invalid': 'invalid',
    'not_ready': 'notReady',
    'fetch_failed': 'fetchFailed',
    'left_before_fetch': 'leftBeforeFetch',
  };

  @override
  final Iterable<Type> types = const <Type>[
    PurchaseEventOutcomeRequestOutcomeEnum,
  ];
  @override
  final String wireName = 'PurchaseEventOutcomeRequestOutcomeEnum';

  @override
  Object serialize(
    Serializers serializers,
    PurchaseEventOutcomeRequestOutcomeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  PurchaseEventOutcomeRequestOutcomeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => PurchaseEventOutcomeRequestOutcomeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$PurchaseEventOutcomeRequest extends PurchaseEventOutcomeRequest {
  @override
  final String? error;
  @override
  final String orderCode;
  @override
  final PurchaseEventOutcomeRequestOutcomeEnum outcome;
  @override
  final bool? relayReady;
  @override
  final String? step;
  @override
  final PurchasePageTimings? timings;

  factory _$PurchaseEventOutcomeRequest([
    void Function(PurchaseEventOutcomeRequestBuilder)? updates,
  ]) => (PurchaseEventOutcomeRequestBuilder()..update(updates))._build();

  _$PurchaseEventOutcomeRequest._({
    this.error,
    required this.orderCode,
    required this.outcome,
    this.relayReady,
    this.step,
    this.timings,
  }) : super._();
  @override
  PurchaseEventOutcomeRequest rebuild(
    void Function(PurchaseEventOutcomeRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  PurchaseEventOutcomeRequestBuilder toBuilder() =>
      PurchaseEventOutcomeRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PurchaseEventOutcomeRequest &&
        error == other.error &&
        orderCode == other.orderCode &&
        outcome == other.outcome &&
        relayReady == other.relayReady &&
        step == other.step &&
        timings == other.timings;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, error.hashCode);
    _$hash = $jc(_$hash, orderCode.hashCode);
    _$hash = $jc(_$hash, outcome.hashCode);
    _$hash = $jc(_$hash, relayReady.hashCode);
    _$hash = $jc(_$hash, step.hashCode);
    _$hash = $jc(_$hash, timings.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PurchaseEventOutcomeRequest')
          ..add('error', error)
          ..add('orderCode', orderCode)
          ..add('outcome', outcome)
          ..add('relayReady', relayReady)
          ..add('step', step)
          ..add('timings', timings))
        .toString();
  }
}

class PurchaseEventOutcomeRequestBuilder
    implements
        Builder<
          PurchaseEventOutcomeRequest,
          PurchaseEventOutcomeRequestBuilder
        > {
  _$PurchaseEventOutcomeRequest? _$v;

  String? _error;
  String? get error => _$this._error;
  set error(String? error) => _$this._error = error;

  String? _orderCode;
  String? get orderCode => _$this._orderCode;
  set orderCode(String? orderCode) => _$this._orderCode = orderCode;

  PurchaseEventOutcomeRequestOutcomeEnum? _outcome;
  PurchaseEventOutcomeRequestOutcomeEnum? get outcome => _$this._outcome;
  set outcome(PurchaseEventOutcomeRequestOutcomeEnum? outcome) =>
      _$this._outcome = outcome;

  bool? _relayReady;
  bool? get relayReady => _$this._relayReady;
  set relayReady(bool? relayReady) => _$this._relayReady = relayReady;

  String? _step;
  String? get step => _$this._step;
  set step(String? step) => _$this._step = step;

  PurchasePageTimingsBuilder? _timings;
  PurchasePageTimingsBuilder get timings =>
      _$this._timings ??= PurchasePageTimingsBuilder();
  set timings(PurchasePageTimingsBuilder? timings) => _$this._timings = timings;

  PurchaseEventOutcomeRequestBuilder() {
    PurchaseEventOutcomeRequest._defaults(this);
  }

  PurchaseEventOutcomeRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _error = $v.error;
      _orderCode = $v.orderCode;
      _outcome = $v.outcome;
      _relayReady = $v.relayReady;
      _step = $v.step;
      _timings = $v.timings?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PurchaseEventOutcomeRequest other) {
    _$v = other as _$PurchaseEventOutcomeRequest;
  }

  @override
  void update(void Function(PurchaseEventOutcomeRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PurchaseEventOutcomeRequest build() => _build();

  _$PurchaseEventOutcomeRequest _build() {
    _$PurchaseEventOutcomeRequest _$result;
    try {
      _$result =
          _$v ??
          _$PurchaseEventOutcomeRequest._(
            error: error,
            orderCode: BuiltValueNullFieldError.checkNotNull(
              orderCode,
              r'PurchaseEventOutcomeRequest',
              'orderCode',
            ),
            outcome: BuiltValueNullFieldError.checkNotNull(
              outcome,
              r'PurchaseEventOutcomeRequest',
              'outcome',
            ),
            relayReady: relayReady,
            step: step,
            timings: _timings?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'timings';
        _timings?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'PurchaseEventOutcomeRequest',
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
