// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'body_create_event_events_post.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BodyCreateEventEventsPost extends BodyCreateEventEventsPost {
  @override
  final ConversionEventCart? cart;
  @override
  final String? clickId;
  @override
  final ConversionEventCustomer? customer;
  @override
  final JsonObject? eventId;
  @override
  final EventType eventType;
  @override
  final BuiltMap<String, JsonObject?>? extraProps;
  @override
  final ConversionEventOrder? order;
  @override
  final ConversionEventProduct? product;
  @override
  final String url;

  factory _$BodyCreateEventEventsPost([
    void Function(BodyCreateEventEventsPostBuilder)? updates,
  ]) => (BodyCreateEventEventsPostBuilder()..update(updates))._build();

  _$BodyCreateEventEventsPost._({
    this.cart,
    this.clickId,
    this.customer,
    this.eventId,
    required this.eventType,
    this.extraProps,
    this.order,
    this.product,
    required this.url,
  }) : super._();
  @override
  BodyCreateEventEventsPost rebuild(
    void Function(BodyCreateEventEventsPostBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  BodyCreateEventEventsPostBuilder toBuilder() =>
      BodyCreateEventEventsPostBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BodyCreateEventEventsPost &&
        cart == other.cart &&
        clickId == other.clickId &&
        customer == other.customer &&
        eventId == other.eventId &&
        eventType == other.eventType &&
        extraProps == other.extraProps &&
        order == other.order &&
        product == other.product &&
        url == other.url;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, cart.hashCode);
    _$hash = $jc(_$hash, clickId.hashCode);
    _$hash = $jc(_$hash, customer.hashCode);
    _$hash = $jc(_$hash, eventId.hashCode);
    _$hash = $jc(_$hash, eventType.hashCode);
    _$hash = $jc(_$hash, extraProps.hashCode);
    _$hash = $jc(_$hash, order.hashCode);
    _$hash = $jc(_$hash, product.hashCode);
    _$hash = $jc(_$hash, url.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BodyCreateEventEventsPost')
          ..add('cart', cart)
          ..add('clickId', clickId)
          ..add('customer', customer)
          ..add('eventId', eventId)
          ..add('eventType', eventType)
          ..add('extraProps', extraProps)
          ..add('order', order)
          ..add('product', product)
          ..add('url', url))
        .toString();
  }
}

class BodyCreateEventEventsPostBuilder
    implements
        Builder<BodyCreateEventEventsPost, BodyCreateEventEventsPostBuilder> {
  _$BodyCreateEventEventsPost? _$v;

  ConversionEventCartBuilder? _cart;
  ConversionEventCartBuilder get cart =>
      _$this._cart ??= ConversionEventCartBuilder();
  set cart(ConversionEventCartBuilder? cart) => _$this._cart = cart;

  String? _clickId;
  String? get clickId => _$this._clickId;
  set clickId(String? clickId) => _$this._clickId = clickId;

  ConversionEventCustomerBuilder? _customer;
  ConversionEventCustomerBuilder get customer =>
      _$this._customer ??= ConversionEventCustomerBuilder();
  set customer(ConversionEventCustomerBuilder? customer) =>
      _$this._customer = customer;

  JsonObject? _eventId;
  JsonObject? get eventId => _$this._eventId;
  set eventId(JsonObject? eventId) => _$this._eventId = eventId;

  EventType? _eventType;
  EventType? get eventType => _$this._eventType;
  set eventType(EventType? eventType) => _$this._eventType = eventType;

  MapBuilder<String, JsonObject?>? _extraProps;
  MapBuilder<String, JsonObject?> get extraProps =>
      _$this._extraProps ??= MapBuilder<String, JsonObject?>();
  set extraProps(MapBuilder<String, JsonObject?>? extraProps) =>
      _$this._extraProps = extraProps;

  ConversionEventOrderBuilder? _order;
  ConversionEventOrderBuilder get order =>
      _$this._order ??= ConversionEventOrderBuilder();
  set order(ConversionEventOrderBuilder? order) => _$this._order = order;

  ConversionEventProductBuilder? _product;
  ConversionEventProductBuilder get product =>
      _$this._product ??= ConversionEventProductBuilder();
  set product(ConversionEventProductBuilder? product) =>
      _$this._product = product;

  String? _url;
  String? get url => _$this._url;
  set url(String? url) => _$this._url = url;

  BodyCreateEventEventsPostBuilder() {
    BodyCreateEventEventsPost._defaults(this);
  }

  BodyCreateEventEventsPostBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _cart = $v.cart?.toBuilder();
      _clickId = $v.clickId;
      _customer = $v.customer?.toBuilder();
      _eventId = $v.eventId;
      _eventType = $v.eventType;
      _extraProps = $v.extraProps?.toBuilder();
      _order = $v.order?.toBuilder();
      _product = $v.product?.toBuilder();
      _url = $v.url;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BodyCreateEventEventsPost other) {
    _$v = other as _$BodyCreateEventEventsPost;
  }

  @override
  void update(void Function(BodyCreateEventEventsPostBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BodyCreateEventEventsPost build() => _build();

  _$BodyCreateEventEventsPost _build() {
    _$BodyCreateEventEventsPost _$result;
    try {
      _$result =
          _$v ??
          _$BodyCreateEventEventsPost._(
            cart: _cart?.build(),
            clickId: clickId,
            customer: _customer?.build(),
            eventId: eventId,
            eventType: BuiltValueNullFieldError.checkNotNull(
              eventType,
              r'BodyCreateEventEventsPost',
              'eventType',
            ),
            extraProps: _extraProps?.build(),
            order: _order?.build(),
            product: _product?.build(),
            url: BuiltValueNullFieldError.checkNotNull(
              url,
              r'BodyCreateEventEventsPost',
              'url',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'cart';
        _cart?.build();

        _$failedField = 'customer';
        _customer?.build();

        _$failedField = 'extraProps';
        _extraProps?.build();
        _$failedField = 'order';
        _order?.build();
        _$failedField = 'product';
        _product?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'BodyCreateEventEventsPost',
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
