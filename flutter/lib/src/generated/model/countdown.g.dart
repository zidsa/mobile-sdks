// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'countdown.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Countdown extends Countdown {
  @override
  final DateTime? date;
  @override
  final int remainingDays;
  @override
  final int remainingHours;
  @override
  final int remainingMinutes;

  factory _$Countdown([void Function(CountdownBuilder)? updates]) =>
      (CountdownBuilder()..update(updates))._build();

  _$Countdown._({
    this.date,
    required this.remainingDays,
    required this.remainingHours,
    required this.remainingMinutes,
  }) : super._();
  @override
  Countdown rebuild(void Function(CountdownBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CountdownBuilder toBuilder() => CountdownBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Countdown &&
        date == other.date &&
        remainingDays == other.remainingDays &&
        remainingHours == other.remainingHours &&
        remainingMinutes == other.remainingMinutes;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, date.hashCode);
    _$hash = $jc(_$hash, remainingDays.hashCode);
    _$hash = $jc(_$hash, remainingHours.hashCode);
    _$hash = $jc(_$hash, remainingMinutes.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Countdown')
          ..add('date', date)
          ..add('remainingDays', remainingDays)
          ..add('remainingHours', remainingHours)
          ..add('remainingMinutes', remainingMinutes))
        .toString();
  }
}

class CountdownBuilder implements Builder<Countdown, CountdownBuilder> {
  _$Countdown? _$v;

  DateTime? _date;
  DateTime? get date => _$this._date;
  set date(DateTime? date) => _$this._date = date;

  int? _remainingDays;
  int? get remainingDays => _$this._remainingDays;
  set remainingDays(int? remainingDays) =>
      _$this._remainingDays = remainingDays;

  int? _remainingHours;
  int? get remainingHours => _$this._remainingHours;
  set remainingHours(int? remainingHours) =>
      _$this._remainingHours = remainingHours;

  int? _remainingMinutes;
  int? get remainingMinutes => _$this._remainingMinutes;
  set remainingMinutes(int? remainingMinutes) =>
      _$this._remainingMinutes = remainingMinutes;

  CountdownBuilder() {
    Countdown._defaults(this);
  }

  CountdownBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _date = $v.date;
      _remainingDays = $v.remainingDays;
      _remainingHours = $v.remainingHours;
      _remainingMinutes = $v.remainingMinutes;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Countdown other) {
    _$v = other as _$Countdown;
  }

  @override
  void update(void Function(CountdownBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Countdown build() => _build();

  _$Countdown _build() {
    final _$result =
        _$v ??
        _$Countdown._(
          date: date,
          remainingDays: BuiltValueNullFieldError.checkNotNull(
            remainingDays,
            r'Countdown',
            'remainingDays',
          ),
          remainingHours: BuiltValueNullFieldError.checkNotNull(
            remainingHours,
            r'Countdown',
            'remainingHours',
          ),
          remainingMinutes: BuiltValueNullFieldError.checkNotNull(
            remainingMinutes,
            r'Countdown',
            'remainingMinutes',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
