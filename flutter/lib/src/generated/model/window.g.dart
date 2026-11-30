// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'window.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Window extends Window {
  @override
  final int endMin;
  @override
  final int startMin;

  factory _$Window([void Function(WindowBuilder)? updates]) =>
      (WindowBuilder()..update(updates))._build();

  _$Window._({required this.endMin, required this.startMin}) : super._();
  @override
  Window rebuild(void Function(WindowBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  WindowBuilder toBuilder() => WindowBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Window &&
        endMin == other.endMin &&
        startMin == other.startMin;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, endMin.hashCode);
    _$hash = $jc(_$hash, startMin.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Window')
          ..add('endMin', endMin)
          ..add('startMin', startMin))
        .toString();
  }
}

class WindowBuilder implements Builder<Window, WindowBuilder> {
  _$Window? _$v;

  int? _endMin;
  int? get endMin => _$this._endMin;
  set endMin(int? endMin) => _$this._endMin = endMin;

  int? _startMin;
  int? get startMin => _$this._startMin;
  set startMin(int? startMin) => _$this._startMin = startMin;

  WindowBuilder() {
    Window._defaults(this);
  }

  WindowBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _endMin = $v.endMin;
      _startMin = $v.startMin;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Window other) {
    _$v = other as _$Window;
  }

  @override
  void update(void Function(WindowBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Window build() => _build();

  _$Window _build() {
    final _$result =
        _$v ??
        _$Window._(
          endMin: BuiltValueNullFieldError.checkNotNull(
            endMin,
            r'Window',
            'endMin',
          ),
          startMin: BuiltValueNullFieldError.checkNotNull(
            startMin,
            r'Window',
            'startMin',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
