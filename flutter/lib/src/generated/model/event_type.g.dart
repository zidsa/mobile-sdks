// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event_type.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const EventType _$pageView = const EventType._('pageView');
const EventType _$viewContent = const EventType._('viewContent');
const EventType _$apiCall = const EventType._('apiCall');
const EventType _$userAction = const EventType._('userAction');
const EventType _$addToCart = const EventType._('addToCart');
const EventType _$initiateCheckout = const EventType._('initiateCheckout');
const EventType _$purchase = const EventType._('purchase');
const EventType _$signup = const EventType._('signup');
const EventType _$login = const EventType._('login');
const EventType _$search = const EventType._('search');
const EventType _$click = const EventType._('click');
const EventType _$conversion = const EventType._('conversion');
const EventType _$addPaymentInfo = const EventType._('addPaymentInfo');

EventType _$valueOf(String name) {
  switch (name) {
    case 'pageView':
      return _$pageView;
    case 'viewContent':
      return _$viewContent;
    case 'apiCall':
      return _$apiCall;
    case 'userAction':
      return _$userAction;
    case 'addToCart':
      return _$addToCart;
    case 'initiateCheckout':
      return _$initiateCheckout;
    case 'purchase':
      return _$purchase;
    case 'signup':
      return _$signup;
    case 'login':
      return _$login;
    case 'search':
      return _$search;
    case 'click':
      return _$click;
    case 'conversion':
      return _$conversion;
    case 'addPaymentInfo':
      return _$addPaymentInfo;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<EventType> _$values = BuiltSet<EventType>(const <EventType>[
  _$pageView,
  _$viewContent,
  _$apiCall,
  _$userAction,
  _$addToCart,
  _$initiateCheckout,
  _$purchase,
  _$signup,
  _$login,
  _$search,
  _$click,
  _$conversion,
  _$addPaymentInfo,
]);

class _$EventTypeMeta {
  const _$EventTypeMeta();
  EventType get pageView => _$pageView;
  EventType get viewContent => _$viewContent;
  EventType get apiCall => _$apiCall;
  EventType get userAction => _$userAction;
  EventType get addToCart => _$addToCart;
  EventType get initiateCheckout => _$initiateCheckout;
  EventType get purchase => _$purchase;
  EventType get signup => _$signup;
  EventType get login => _$login;
  EventType get search => _$search;
  EventType get click => _$click;
  EventType get conversion => _$conversion;
  EventType get addPaymentInfo => _$addPaymentInfo;
  EventType valueOf(String name) => _$valueOf(name);
  BuiltSet<EventType> get values => _$values;
}

mixin _$EventTypeMixin {
  // ignore: non_constant_identifier_names
  _$EventTypeMeta get EventType => const _$EventTypeMeta();
}

Serializer<EventType> _$eventTypeSerializer = _$EventTypeSerializer();

class _$EventTypeSerializer implements PrimitiveSerializer<EventType> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'pageView': 'page_view',
    'viewContent': 'view_content',
    'apiCall': 'api_call',
    'userAction': 'user_action',
    'addToCart': 'add_to_cart',
    'initiateCheckout': 'initiate_checkout',
    'purchase': 'purchase',
    'signup': 'signup',
    'login': 'login',
    'search': 'search',
    'click': 'click',
    'conversion': 'conversion',
    'addPaymentInfo': 'add_payment_info',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'page_view': 'pageView',
    'view_content': 'viewContent',
    'api_call': 'apiCall',
    'user_action': 'userAction',
    'add_to_cart': 'addToCart',
    'initiate_checkout': 'initiateCheckout',
    'purchase': 'purchase',
    'signup': 'signup',
    'login': 'login',
    'search': 'search',
    'click': 'click',
    'conversion': 'conversion',
    'add_payment_info': 'addPaymentInfo',
  };

  @override
  final Iterable<Type> types = const <Type>[EventType];
  @override
  final String wireName = 'EventType';

  @override
  Object serialize(
    Serializers serializers,
    EventType object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  EventType deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => EventType.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
