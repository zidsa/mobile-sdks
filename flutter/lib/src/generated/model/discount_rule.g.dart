// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'discount_rule.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const DiscountRuleConditionsCriteriaEnum
_$discountRuleConditionsCriteriaEnum_all =
    const DiscountRuleConditionsCriteriaEnum._('all');
const DiscountRuleConditionsCriteriaEnum
_$discountRuleConditionsCriteriaEnum_any =
    const DiscountRuleConditionsCriteriaEnum._('any');
const DiscountRuleConditionsCriteriaEnum
_$discountRuleConditionsCriteriaEnum_none =
    const DiscountRuleConditionsCriteriaEnum._('none');

DiscountRuleConditionsCriteriaEnum _$discountRuleConditionsCriteriaEnumValueOf(
  String name,
) {
  switch (name) {
    case 'all':
      return _$discountRuleConditionsCriteriaEnum_all;
    case 'any':
      return _$discountRuleConditionsCriteriaEnum_any;
    case 'none':
      return _$discountRuleConditionsCriteriaEnum_none;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<DiscountRuleConditionsCriteriaEnum>
_$discountRuleConditionsCriteriaEnumValues =
    BuiltSet<DiscountRuleConditionsCriteriaEnum>(
      const <DiscountRuleConditionsCriteriaEnum>[
        _$discountRuleConditionsCriteriaEnum_all,
        _$discountRuleConditionsCriteriaEnum_any,
        _$discountRuleConditionsCriteriaEnum_none,
      ],
    );

Serializer<DiscountRuleConditionsCriteriaEnum>
_$discountRuleConditionsCriteriaEnumSerializer =
    _$DiscountRuleConditionsCriteriaEnumSerializer();

class _$DiscountRuleConditionsCriteriaEnumSerializer
    implements PrimitiveSerializer<DiscountRuleConditionsCriteriaEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'all': 'all',
    'any': 'any',
    'none': 'none',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'all': 'all',
    'any': 'any',
    'none': 'none',
  };

  @override
  final Iterable<Type> types = const <Type>[DiscountRuleConditionsCriteriaEnum];
  @override
  final String wireName = 'DiscountRuleConditionsCriteriaEnum';

  @override
  Object serialize(
    Serializers serializers,
    DiscountRuleConditionsCriteriaEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  DiscountRuleConditionsCriteriaEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => DiscountRuleConditionsCriteriaEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$DiscountRule extends DiscountRule {
  @override
  final BuiltList<DiscountAction> actions;
  @override
  final bool? autoAdding;
  @override
  final String? channel;
  @override
  final BuiltMap<String, JsonObject?>? channelName;
  @override
  final String code;
  @override
  final BuiltList<DiscountCondition> conditions;
  @override
  final DiscountRuleConditionsCriteriaEnum conditionsCriteria;
  @override
  final String description;
  @override
  final bool enabled;
  @override
  final DateTime? endDate;
  @override
  final JsonObject? id;
  @override
  final BuiltMap<String, JsonObject?>? meta;
  @override
  final String name;
  @override
  final DateTime? startDate;
  @override
  final String statusCode;
  @override
  final int? usesCustomer;
  @override
  final int? usesTotal;

  factory _$DiscountRule([void Function(DiscountRuleBuilder)? updates]) =>
      (DiscountRuleBuilder()..update(updates))._build();

  _$DiscountRule._({
    required this.actions,
    this.autoAdding,
    this.channel,
    this.channelName,
    required this.code,
    required this.conditions,
    required this.conditionsCriteria,
    required this.description,
    required this.enabled,
    this.endDate,
    this.id,
    this.meta,
    required this.name,
    this.startDate,
    required this.statusCode,
    this.usesCustomer,
    this.usesTotal,
  }) : super._();
  @override
  DiscountRule rebuild(void Function(DiscountRuleBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  DiscountRuleBuilder toBuilder() => DiscountRuleBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DiscountRule &&
        actions == other.actions &&
        autoAdding == other.autoAdding &&
        channel == other.channel &&
        channelName == other.channelName &&
        code == other.code &&
        conditions == other.conditions &&
        conditionsCriteria == other.conditionsCriteria &&
        description == other.description &&
        enabled == other.enabled &&
        endDate == other.endDate &&
        id == other.id &&
        meta == other.meta &&
        name == other.name &&
        startDate == other.startDate &&
        statusCode == other.statusCode &&
        usesCustomer == other.usesCustomer &&
        usesTotal == other.usesTotal;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, actions.hashCode);
    _$hash = $jc(_$hash, autoAdding.hashCode);
    _$hash = $jc(_$hash, channel.hashCode);
    _$hash = $jc(_$hash, channelName.hashCode);
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, conditions.hashCode);
    _$hash = $jc(_$hash, conditionsCriteria.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, enabled.hashCode);
    _$hash = $jc(_$hash, endDate.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, meta.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, startDate.hashCode);
    _$hash = $jc(_$hash, statusCode.hashCode);
    _$hash = $jc(_$hash, usesCustomer.hashCode);
    _$hash = $jc(_$hash, usesTotal.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'DiscountRule')
          ..add('actions', actions)
          ..add('autoAdding', autoAdding)
          ..add('channel', channel)
          ..add('channelName', channelName)
          ..add('code', code)
          ..add('conditions', conditions)
          ..add('conditionsCriteria', conditionsCriteria)
          ..add('description', description)
          ..add('enabled', enabled)
          ..add('endDate', endDate)
          ..add('id', id)
          ..add('meta', meta)
          ..add('name', name)
          ..add('startDate', startDate)
          ..add('statusCode', statusCode)
          ..add('usesCustomer', usesCustomer)
          ..add('usesTotal', usesTotal))
        .toString();
  }
}

class DiscountRuleBuilder
    implements Builder<DiscountRule, DiscountRuleBuilder> {
  _$DiscountRule? _$v;

  ListBuilder<DiscountAction>? _actions;
  ListBuilder<DiscountAction> get actions =>
      _$this._actions ??= ListBuilder<DiscountAction>();
  set actions(ListBuilder<DiscountAction>? actions) =>
      _$this._actions = actions;

  bool? _autoAdding;
  bool? get autoAdding => _$this._autoAdding;
  set autoAdding(bool? autoAdding) => _$this._autoAdding = autoAdding;

  String? _channel;
  String? get channel => _$this._channel;
  set channel(String? channel) => _$this._channel = channel;

  MapBuilder<String, JsonObject?>? _channelName;
  MapBuilder<String, JsonObject?> get channelName =>
      _$this._channelName ??= MapBuilder<String, JsonObject?>();
  set channelName(MapBuilder<String, JsonObject?>? channelName) =>
      _$this._channelName = channelName;

  String? _code;
  String? get code => _$this._code;
  set code(String? code) => _$this._code = code;

  ListBuilder<DiscountCondition>? _conditions;
  ListBuilder<DiscountCondition> get conditions =>
      _$this._conditions ??= ListBuilder<DiscountCondition>();
  set conditions(ListBuilder<DiscountCondition>? conditions) =>
      _$this._conditions = conditions;

  DiscountRuleConditionsCriteriaEnum? _conditionsCriteria;
  DiscountRuleConditionsCriteriaEnum? get conditionsCriteria =>
      _$this._conditionsCriteria;
  set conditionsCriteria(
    DiscountRuleConditionsCriteriaEnum? conditionsCriteria,
  ) => _$this._conditionsCriteria = conditionsCriteria;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  bool? _enabled;
  bool? get enabled => _$this._enabled;
  set enabled(bool? enabled) => _$this._enabled = enabled;

  DateTime? _endDate;
  DateTime? get endDate => _$this._endDate;
  set endDate(DateTime? endDate) => _$this._endDate = endDate;

  JsonObject? _id;
  JsonObject? get id => _$this._id;
  set id(JsonObject? id) => _$this._id = id;

  MapBuilder<String, JsonObject?>? _meta;
  MapBuilder<String, JsonObject?> get meta =>
      _$this._meta ??= MapBuilder<String, JsonObject?>();
  set meta(MapBuilder<String, JsonObject?>? meta) => _$this._meta = meta;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  DateTime? _startDate;
  DateTime? get startDate => _$this._startDate;
  set startDate(DateTime? startDate) => _$this._startDate = startDate;

  String? _statusCode;
  String? get statusCode => _$this._statusCode;
  set statusCode(String? statusCode) => _$this._statusCode = statusCode;

  int? _usesCustomer;
  int? get usesCustomer => _$this._usesCustomer;
  set usesCustomer(int? usesCustomer) => _$this._usesCustomer = usesCustomer;

  int? _usesTotal;
  int? get usesTotal => _$this._usesTotal;
  set usesTotal(int? usesTotal) => _$this._usesTotal = usesTotal;

  DiscountRuleBuilder() {
    DiscountRule._defaults(this);
  }

  DiscountRuleBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _actions = $v.actions.toBuilder();
      _autoAdding = $v.autoAdding;
      _channel = $v.channel;
      _channelName = $v.channelName?.toBuilder();
      _code = $v.code;
      _conditions = $v.conditions.toBuilder();
      _conditionsCriteria = $v.conditionsCriteria;
      _description = $v.description;
      _enabled = $v.enabled;
      _endDate = $v.endDate;
      _id = $v.id;
      _meta = $v.meta?.toBuilder();
      _name = $v.name;
      _startDate = $v.startDate;
      _statusCode = $v.statusCode;
      _usesCustomer = $v.usesCustomer;
      _usesTotal = $v.usesTotal;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DiscountRule other) {
    _$v = other as _$DiscountRule;
  }

  @override
  void update(void Function(DiscountRuleBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  DiscountRule build() => _build();

  _$DiscountRule _build() {
    _$DiscountRule _$result;
    try {
      _$result =
          _$v ??
          _$DiscountRule._(
            actions: actions.build(),
            autoAdding: autoAdding,
            channel: channel,
            channelName: _channelName?.build(),
            code: BuiltValueNullFieldError.checkNotNull(
              code,
              r'DiscountRule',
              'code',
            ),
            conditions: conditions.build(),
            conditionsCriteria: BuiltValueNullFieldError.checkNotNull(
              conditionsCriteria,
              r'DiscountRule',
              'conditionsCriteria',
            ),
            description: BuiltValueNullFieldError.checkNotNull(
              description,
              r'DiscountRule',
              'description',
            ),
            enabled: BuiltValueNullFieldError.checkNotNull(
              enabled,
              r'DiscountRule',
              'enabled',
            ),
            endDate: endDate,
            id: id,
            meta: _meta?.build(),
            name: BuiltValueNullFieldError.checkNotNull(
              name,
              r'DiscountRule',
              'name',
            ),
            startDate: startDate,
            statusCode: BuiltValueNullFieldError.checkNotNull(
              statusCode,
              r'DiscountRule',
              'statusCode',
            ),
            usesCustomer: usesCustomer,
            usesTotal: usesTotal,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'actions';
        actions.build();

        _$failedField = 'channelName';
        _channelName?.build();

        _$failedField = 'conditions';
        conditions.build();

        _$failedField = 'meta';
        _meta?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'DiscountRule',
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
