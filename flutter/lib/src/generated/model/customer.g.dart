// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Customer extends Customer {
  @override
  final String createdAt;
  @override
  final String? email;
  @override
  final String? hashedEmail;
  @override
  final String hashedId;
  @override
  final String hashedMobile;
  @override
  final int id;
  @override
  final bool isNewsletterSubscriber;
  @override
  final String? mobile;
  @override
  final BuiltMap<String, String>? mobileObject;
  @override
  final String name;
  @override
  final String updatedAt;
  @override
  final bool verified;

  factory _$Customer([void Function(CustomerBuilder)? updates]) =>
      (CustomerBuilder()..update(updates))._build();

  _$Customer._({
    required this.createdAt,
    this.email,
    this.hashedEmail,
    required this.hashedId,
    required this.hashedMobile,
    required this.id,
    required this.isNewsletterSubscriber,
    this.mobile,
    this.mobileObject,
    required this.name,
    required this.updatedAt,
    required this.verified,
  }) : super._();
  @override
  Customer rebuild(void Function(CustomerBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CustomerBuilder toBuilder() => CustomerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Customer &&
        createdAt == other.createdAt &&
        email == other.email &&
        hashedEmail == other.hashedEmail &&
        hashedId == other.hashedId &&
        hashedMobile == other.hashedMobile &&
        id == other.id &&
        isNewsletterSubscriber == other.isNewsletterSubscriber &&
        mobile == other.mobile &&
        mobileObject == other.mobileObject &&
        name == other.name &&
        updatedAt == other.updatedAt &&
        verified == other.verified;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, hashedEmail.hashCode);
    _$hash = $jc(_$hash, hashedId.hashCode);
    _$hash = $jc(_$hash, hashedMobile.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, isNewsletterSubscriber.hashCode);
    _$hash = $jc(_$hash, mobile.hashCode);
    _$hash = $jc(_$hash, mobileObject.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jc(_$hash, verified.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Customer')
          ..add('createdAt', createdAt)
          ..add('email', email)
          ..add('hashedEmail', hashedEmail)
          ..add('hashedId', hashedId)
          ..add('hashedMobile', hashedMobile)
          ..add('id', id)
          ..add('isNewsletterSubscriber', isNewsletterSubscriber)
          ..add('mobile', mobile)
          ..add('mobileObject', mobileObject)
          ..add('name', name)
          ..add('updatedAt', updatedAt)
          ..add('verified', verified))
        .toString();
  }
}

class CustomerBuilder implements Builder<Customer, CustomerBuilder> {
  _$Customer? _$v;

  String? _createdAt;
  String? get createdAt => _$this._createdAt;
  set createdAt(String? createdAt) => _$this._createdAt = createdAt;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  String? _hashedEmail;
  String? get hashedEmail => _$this._hashedEmail;
  set hashedEmail(String? hashedEmail) => _$this._hashedEmail = hashedEmail;

  String? _hashedId;
  String? get hashedId => _$this._hashedId;
  set hashedId(String? hashedId) => _$this._hashedId = hashedId;

  String? _hashedMobile;
  String? get hashedMobile => _$this._hashedMobile;
  set hashedMobile(String? hashedMobile) => _$this._hashedMobile = hashedMobile;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  bool? _isNewsletterSubscriber;
  bool? get isNewsletterSubscriber => _$this._isNewsletterSubscriber;
  set isNewsletterSubscriber(bool? isNewsletterSubscriber) =>
      _$this._isNewsletterSubscriber = isNewsletterSubscriber;

  String? _mobile;
  String? get mobile => _$this._mobile;
  set mobile(String? mobile) => _$this._mobile = mobile;

  MapBuilder<String, String>? _mobileObject;
  MapBuilder<String, String> get mobileObject =>
      _$this._mobileObject ??= MapBuilder<String, String>();
  set mobileObject(MapBuilder<String, String>? mobileObject) =>
      _$this._mobileObject = mobileObject;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _updatedAt;
  String? get updatedAt => _$this._updatedAt;
  set updatedAt(String? updatedAt) => _$this._updatedAt = updatedAt;

  bool? _verified;
  bool? get verified => _$this._verified;
  set verified(bool? verified) => _$this._verified = verified;

  CustomerBuilder() {
    Customer._defaults(this);
  }

  CustomerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _createdAt = $v.createdAt;
      _email = $v.email;
      _hashedEmail = $v.hashedEmail;
      _hashedId = $v.hashedId;
      _hashedMobile = $v.hashedMobile;
      _id = $v.id;
      _isNewsletterSubscriber = $v.isNewsletterSubscriber;
      _mobile = $v.mobile;
      _mobileObject = $v.mobileObject?.toBuilder();
      _name = $v.name;
      _updatedAt = $v.updatedAt;
      _verified = $v.verified;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Customer other) {
    _$v = other as _$Customer;
  }

  @override
  void update(void Function(CustomerBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Customer build() => _build();

  _$Customer _build() {
    _$Customer _$result;
    try {
      _$result =
          _$v ??
          _$Customer._(
            createdAt: BuiltValueNullFieldError.checkNotNull(
              createdAt,
              r'Customer',
              'createdAt',
            ),
            email: email,
            hashedEmail: hashedEmail,
            hashedId: BuiltValueNullFieldError.checkNotNull(
              hashedId,
              r'Customer',
              'hashedId',
            ),
            hashedMobile: BuiltValueNullFieldError.checkNotNull(
              hashedMobile,
              r'Customer',
              'hashedMobile',
            ),
            id: BuiltValueNullFieldError.checkNotNull(id, r'Customer', 'id'),
            isNewsletterSubscriber: BuiltValueNullFieldError.checkNotNull(
              isNewsletterSubscriber,
              r'Customer',
              'isNewsletterSubscriber',
            ),
            mobile: mobile,
            mobileObject: _mobileObject?.build(),
            name: BuiltValueNullFieldError.checkNotNull(
              name,
              r'Customer',
              'name',
            ),
            updatedAt: BuiltValueNullFieldError.checkNotNull(
              updatedAt,
              r'Customer',
              'updatedAt',
            ),
            verified: BuiltValueNullFieldError.checkNotNull(
              verified,
              r'Customer',
              'verified',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'mobileObject';
        _mobileObject?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'Customer',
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
