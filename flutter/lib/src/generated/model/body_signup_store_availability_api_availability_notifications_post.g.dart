// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'body_signup_store_availability_api_availability_notifications_post.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BodySignupStoreAvailabilityApiAvailabilityNotificationsPost
    extends BodySignupStoreAvailabilityApiAvailabilityNotificationsPost {
  @override
  final String email;

  factory _$BodySignupStoreAvailabilityApiAvailabilityNotificationsPost([
    void Function(
      BodySignupStoreAvailabilityApiAvailabilityNotificationsPostBuilder,
    )?
    updates,
  ]) =>
      (BodySignupStoreAvailabilityApiAvailabilityNotificationsPostBuilder()
            ..update(updates))
          ._build();

  _$BodySignupStoreAvailabilityApiAvailabilityNotificationsPost._({
    required this.email,
  }) : super._();
  @override
  BodySignupStoreAvailabilityApiAvailabilityNotificationsPost rebuild(
    void Function(
      BodySignupStoreAvailabilityApiAvailabilityNotificationsPostBuilder,
    )
    updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  BodySignupStoreAvailabilityApiAvailabilityNotificationsPostBuilder
  toBuilder() =>
      BodySignupStoreAvailabilityApiAvailabilityNotificationsPostBuilder()
        ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other
            is BodySignupStoreAvailabilityApiAvailabilityNotificationsPost &&
        email == other.email;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'BodySignupStoreAvailabilityApiAvailabilityNotificationsPost',
    )..add('email', email)).toString();
  }
}

class BodySignupStoreAvailabilityApiAvailabilityNotificationsPostBuilder
    implements
        Builder<
          BodySignupStoreAvailabilityApiAvailabilityNotificationsPost,
          BodySignupStoreAvailabilityApiAvailabilityNotificationsPostBuilder
        > {
  _$BodySignupStoreAvailabilityApiAvailabilityNotificationsPost? _$v;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  BodySignupStoreAvailabilityApiAvailabilityNotificationsPostBuilder() {
    BodySignupStoreAvailabilityApiAvailabilityNotificationsPost._defaults(this);
  }

  BodySignupStoreAvailabilityApiAvailabilityNotificationsPostBuilder
  get _$this {
    final $v = _$v;
    if ($v != null) {
      _email = $v.email;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(
    BodySignupStoreAvailabilityApiAvailabilityNotificationsPost other,
  ) {
    _$v =
        other as _$BodySignupStoreAvailabilityApiAvailabilityNotificationsPost;
  }

  @override
  void update(
    void Function(
      BodySignupStoreAvailabilityApiAvailabilityNotificationsPostBuilder,
    )?
    updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  BodySignupStoreAvailabilityApiAvailabilityNotificationsPost build() =>
      _build();

  _$BodySignupStoreAvailabilityApiAvailabilityNotificationsPost _build() {
    final _$result =
        _$v ??
        _$BodySignupStoreAvailabilityApiAvailabilityNotificationsPost._(
          email: BuiltValueNullFieldError.checkNotNull(
            email,
            r'BodySignupStoreAvailabilityApiAvailabilityNotificationsPost',
            'email',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
