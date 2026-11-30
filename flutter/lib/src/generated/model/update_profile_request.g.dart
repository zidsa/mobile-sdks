// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_profile_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$UpdateProfileRequest extends UpdateProfileRequest {
  @override
  final String? birthDate;
  @override
  final String? email;
  @override
  final String? gender;
  @override
  final bool? isNewsletterSubscriber;
  @override
  final String? name;

  factory _$UpdateProfileRequest([
    void Function(UpdateProfileRequestBuilder)? updates,
  ]) => (UpdateProfileRequestBuilder()..update(updates))._build();

  _$UpdateProfileRequest._({
    this.birthDate,
    this.email,
    this.gender,
    this.isNewsletterSubscriber,
    this.name,
  }) : super._();
  @override
  UpdateProfileRequest rebuild(
    void Function(UpdateProfileRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  UpdateProfileRequestBuilder toBuilder() =>
      UpdateProfileRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UpdateProfileRequest &&
        birthDate == other.birthDate &&
        email == other.email &&
        gender == other.gender &&
        isNewsletterSubscriber == other.isNewsletterSubscriber &&
        name == other.name;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, birthDate.hashCode);
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, gender.hashCode);
    _$hash = $jc(_$hash, isNewsletterSubscriber.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'UpdateProfileRequest')
          ..add('birthDate', birthDate)
          ..add('email', email)
          ..add('gender', gender)
          ..add('isNewsletterSubscriber', isNewsletterSubscriber)
          ..add('name', name))
        .toString();
  }
}

class UpdateProfileRequestBuilder
    implements Builder<UpdateProfileRequest, UpdateProfileRequestBuilder> {
  _$UpdateProfileRequest? _$v;

  String? _birthDate;
  String? get birthDate => _$this._birthDate;
  set birthDate(String? birthDate) => _$this._birthDate = birthDate;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  String? _gender;
  String? get gender => _$this._gender;
  set gender(String? gender) => _$this._gender = gender;

  bool? _isNewsletterSubscriber;
  bool? get isNewsletterSubscriber => _$this._isNewsletterSubscriber;
  set isNewsletterSubscriber(bool? isNewsletterSubscriber) =>
      _$this._isNewsletterSubscriber = isNewsletterSubscriber;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  UpdateProfileRequestBuilder() {
    UpdateProfileRequest._defaults(this);
  }

  UpdateProfileRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _birthDate = $v.birthDate;
      _email = $v.email;
      _gender = $v.gender;
      _isNewsletterSubscriber = $v.isNewsletterSubscriber;
      _name = $v.name;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UpdateProfileRequest other) {
    _$v = other as _$UpdateProfileRequest;
  }

  @override
  void update(void Function(UpdateProfileRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UpdateProfileRequest build() => _build();

  _$UpdateProfileRequest _build() {
    final _$result =
        _$v ??
        _$UpdateProfileRequest._(
          birthDate: birthDate,
          email: email,
          gender: gender,
          isNewsletterSubscriber: isNewsletterSubscriber,
          name: name,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
