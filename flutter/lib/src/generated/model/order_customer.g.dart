// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_customer.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$OrderCustomer extends OrderCustomer {
  @override
  final String? email;
  @override
  final int id;
  @override
  final String? mobile;
  @override
  final String name;
  @override
  final String? note;
  @override
  final String? type;
  @override
  final bool verified;

  factory _$OrderCustomer([void Function(OrderCustomerBuilder)? updates]) =>
      (OrderCustomerBuilder()..update(updates))._build();

  _$OrderCustomer._({
    this.email,
    required this.id,
    this.mobile,
    required this.name,
    this.note,
    this.type,
    required this.verified,
  }) : super._();
  @override
  OrderCustomer rebuild(void Function(OrderCustomerBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  OrderCustomerBuilder toBuilder() => OrderCustomerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is OrderCustomer &&
        email == other.email &&
        id == other.id &&
        mobile == other.mobile &&
        name == other.name &&
        note == other.note &&
        type == other.type &&
        verified == other.verified;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, mobile.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, note.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, verified.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'OrderCustomer')
          ..add('email', email)
          ..add('id', id)
          ..add('mobile', mobile)
          ..add('name', name)
          ..add('note', note)
          ..add('type', type)
          ..add('verified', verified))
        .toString();
  }
}

class OrderCustomerBuilder
    implements Builder<OrderCustomer, OrderCustomerBuilder> {
  _$OrderCustomer? _$v;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _mobile;
  String? get mobile => _$this._mobile;
  set mobile(String? mobile) => _$this._mobile = mobile;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _note;
  String? get note => _$this._note;
  set note(String? note) => _$this._note = note;

  String? _type;
  String? get type => _$this._type;
  set type(String? type) => _$this._type = type;

  bool? _verified;
  bool? get verified => _$this._verified;
  set verified(bool? verified) => _$this._verified = verified;

  OrderCustomerBuilder() {
    OrderCustomer._defaults(this);
  }

  OrderCustomerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _email = $v.email;
      _id = $v.id;
      _mobile = $v.mobile;
      _name = $v.name;
      _note = $v.note;
      _type = $v.type;
      _verified = $v.verified;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(OrderCustomer other) {
    _$v = other as _$OrderCustomer;
  }

  @override
  void update(void Function(OrderCustomerBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  OrderCustomer build() => _build();

  _$OrderCustomer _build() {
    final _$result =
        _$v ??
        _$OrderCustomer._(
          email: email,
          id: BuiltValueNullFieldError.checkNotNull(id, r'OrderCustomer', 'id'),
          mobile: mobile,
          name: BuiltValueNullFieldError.checkNotNull(
            name,
            r'OrderCustomer',
            'name',
          ),
          note: note,
          type: type,
          verified: BuiltValueNullFieldError.checkNotNull(
            verified,
            r'OrderCustomer',
            'verified',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
