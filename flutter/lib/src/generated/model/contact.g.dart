// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contact.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Contact extends Contact {
  @override
  final String? businessCenter;
  @override
  final String? businessCenterToken;
  @override
  final String? email;
  @override
  final String? facebook;
  @override
  final String? instagram;
  @override
  final String? phone;
  @override
  final String? snapchat;
  @override
  final String? tiktok;
  @override
  final String? title;
  @override
  final String? twitter;
  @override
  final String? website;

  factory _$Contact([void Function(ContactBuilder)? updates]) =>
      (ContactBuilder()..update(updates))._build();

  _$Contact._({
    this.businessCenter,
    this.businessCenterToken,
    this.email,
    this.facebook,
    this.instagram,
    this.phone,
    this.snapchat,
    this.tiktok,
    this.title,
    this.twitter,
    this.website,
  }) : super._();
  @override
  Contact rebuild(void Function(ContactBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ContactBuilder toBuilder() => ContactBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Contact &&
        businessCenter == other.businessCenter &&
        businessCenterToken == other.businessCenterToken &&
        email == other.email &&
        facebook == other.facebook &&
        instagram == other.instagram &&
        phone == other.phone &&
        snapchat == other.snapchat &&
        tiktok == other.tiktok &&
        title == other.title &&
        twitter == other.twitter &&
        website == other.website;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, businessCenter.hashCode);
    _$hash = $jc(_$hash, businessCenterToken.hashCode);
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, facebook.hashCode);
    _$hash = $jc(_$hash, instagram.hashCode);
    _$hash = $jc(_$hash, phone.hashCode);
    _$hash = $jc(_$hash, snapchat.hashCode);
    _$hash = $jc(_$hash, tiktok.hashCode);
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, twitter.hashCode);
    _$hash = $jc(_$hash, website.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Contact')
          ..add('businessCenter', businessCenter)
          ..add('businessCenterToken', businessCenterToken)
          ..add('email', email)
          ..add('facebook', facebook)
          ..add('instagram', instagram)
          ..add('phone', phone)
          ..add('snapchat', snapchat)
          ..add('tiktok', tiktok)
          ..add('title', title)
          ..add('twitter', twitter)
          ..add('website', website))
        .toString();
  }
}

class ContactBuilder implements Builder<Contact, ContactBuilder> {
  _$Contact? _$v;

  String? _businessCenter;
  String? get businessCenter => _$this._businessCenter;
  set businessCenter(String? businessCenter) =>
      _$this._businessCenter = businessCenter;

  String? _businessCenterToken;
  String? get businessCenterToken => _$this._businessCenterToken;
  set businessCenterToken(String? businessCenterToken) =>
      _$this._businessCenterToken = businessCenterToken;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  String? _facebook;
  String? get facebook => _$this._facebook;
  set facebook(String? facebook) => _$this._facebook = facebook;

  String? _instagram;
  String? get instagram => _$this._instagram;
  set instagram(String? instagram) => _$this._instagram = instagram;

  String? _phone;
  String? get phone => _$this._phone;
  set phone(String? phone) => _$this._phone = phone;

  String? _snapchat;
  String? get snapchat => _$this._snapchat;
  set snapchat(String? snapchat) => _$this._snapchat = snapchat;

  String? _tiktok;
  String? get tiktok => _$this._tiktok;
  set tiktok(String? tiktok) => _$this._tiktok = tiktok;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  String? _twitter;
  String? get twitter => _$this._twitter;
  set twitter(String? twitter) => _$this._twitter = twitter;

  String? _website;
  String? get website => _$this._website;
  set website(String? website) => _$this._website = website;

  ContactBuilder() {
    Contact._defaults(this);
  }

  ContactBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _businessCenter = $v.businessCenter;
      _businessCenterToken = $v.businessCenterToken;
      _email = $v.email;
      _facebook = $v.facebook;
      _instagram = $v.instagram;
      _phone = $v.phone;
      _snapchat = $v.snapchat;
      _tiktok = $v.tiktok;
      _title = $v.title;
      _twitter = $v.twitter;
      _website = $v.website;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Contact other) {
    _$v = other as _$Contact;
  }

  @override
  void update(void Function(ContactBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Contact build() => _build();

  _$Contact _build() {
    final _$result =
        _$v ??
        _$Contact._(
          businessCenter: businessCenter,
          businessCenterToken: businessCenterToken,
          email: email,
          facebook: facebook,
          instagram: instagram,
          phone: phone,
          snapchat: snapchat,
          tiktok: tiktok,
          title: title,
          twitter: twitter,
          website: website,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
