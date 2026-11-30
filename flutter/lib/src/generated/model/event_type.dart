//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'event_type.g.dart';

class EventType extends EnumClass {

  /// Event types for different user actions
  @BuiltValueEnumConst(wireName: r'page_view')
  static const EventType pageView = _$pageView;
  /// Event types for different user actions
  @BuiltValueEnumConst(wireName: r'view_content')
  static const EventType viewContent = _$viewContent;
  /// Event types for different user actions
  @BuiltValueEnumConst(wireName: r'api_call')
  static const EventType apiCall = _$apiCall;
  /// Event types for different user actions
  @BuiltValueEnumConst(wireName: r'user_action')
  static const EventType userAction = _$userAction;
  /// Event types for different user actions
  @BuiltValueEnumConst(wireName: r'add_to_cart')
  static const EventType addToCart = _$addToCart;
  /// Event types for different user actions
  @BuiltValueEnumConst(wireName: r'initiate_checkout')
  static const EventType initiateCheckout = _$initiateCheckout;
  /// Event types for different user actions
  @BuiltValueEnumConst(wireName: r'purchase')
  static const EventType purchase = _$purchase;
  /// Event types for different user actions
  @BuiltValueEnumConst(wireName: r'signup')
  static const EventType signup = _$signup;
  /// Event types for different user actions
  @BuiltValueEnumConst(wireName: r'login')
  static const EventType login = _$login;
  /// Event types for different user actions
  @BuiltValueEnumConst(wireName: r'search')
  static const EventType search = _$search;
  /// Event types for different user actions
  @BuiltValueEnumConst(wireName: r'click')
  static const EventType click = _$click;
  /// Event types for different user actions
  @BuiltValueEnumConst(wireName: r'conversion')
  static const EventType conversion = _$conversion;
  /// Event types for different user actions
  @BuiltValueEnumConst(wireName: r'add_payment_info')
  static const EventType addPaymentInfo = _$addPaymentInfo;

  static Serializer<EventType> get serializer => _$eventTypeSerializer;

  const EventType._(String name): super(name);

  static BuiltSet<EventType> get values => _$values;
  static EventType valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class EventTypeMixin = Object with _$EventTypeMixin;

