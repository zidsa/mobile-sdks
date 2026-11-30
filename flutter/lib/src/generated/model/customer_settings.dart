//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'customer_settings.g.dart';

/// CustomerSettings
///
/// Properties:
/// * [gmapsInAddressEnabled] 
/// * [gmapsInAddressMandatory] 
/// * [gmapsOrSplEnabled] 
/// * [googleMaps] 
/// * [isCustomersEmailMandatory] 
/// * [loginByEmailEnabled] 
/// * [loginBySmsEnabled] 
/// * [loginByWhatsappEnabled] 
/// * [showLoginAsPopup] 
/// * [showMarketingConsentCheckboxInLogin] 
/// * [splInAddressEnabled] 
@BuiltValue()
abstract class CustomerSettings implements Built<CustomerSettings, CustomerSettingsBuilder> {
  @BuiltValueField(wireName: r'gmaps_in_address_enabled')
  bool? get gmapsInAddressEnabled;

  @BuiltValueField(wireName: r'gmaps_in_address_mandatory')
  bool? get gmapsInAddressMandatory;

  @BuiltValueField(wireName: r'gmaps_or_spl_enabled')
  bool? get gmapsOrSplEnabled;

  @BuiltValueField(wireName: r'google_maps')
  BuiltMap<String, JsonObject?>? get googleMaps;

  @BuiltValueField(wireName: r'is_customers_email_mandatory')
  bool? get isCustomersEmailMandatory;

  @BuiltValueField(wireName: r'login_by_email_enabled')
  bool? get loginByEmailEnabled;

  @BuiltValueField(wireName: r'login_by_sms_enabled')
  bool? get loginBySmsEnabled;

  @BuiltValueField(wireName: r'login_by_whatsapp_enabled')
  bool? get loginByWhatsappEnabled;

  @BuiltValueField(wireName: r'show_login_as_popup')
  bool? get showLoginAsPopup;

  @BuiltValueField(wireName: r'show_marketing_consent_checkbox_in_login')
  bool? get showMarketingConsentCheckboxInLogin;

  @BuiltValueField(wireName: r'spl_in_address_enabled')
  bool? get splInAddressEnabled;

  CustomerSettings._();

  factory CustomerSettings([void updates(CustomerSettingsBuilder b)]) = _$CustomerSettings;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CustomerSettingsBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CustomerSettings> get serializer => _$CustomerSettingsSerializer();
}

class _$CustomerSettingsSerializer implements PrimitiveSerializer<CustomerSettings> {
  @override
  final Iterable<Type> types = const [CustomerSettings, _$CustomerSettings];

  @override
  final String wireName = r'CustomerSettings';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CustomerSettings object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.gmapsInAddressEnabled != null) {
      yield r'gmaps_in_address_enabled';
      yield serializers.serialize(
        object.gmapsInAddressEnabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.gmapsInAddressMandatory != null) {
      yield r'gmaps_in_address_mandatory';
      yield serializers.serialize(
        object.gmapsInAddressMandatory,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.gmapsOrSplEnabled != null) {
      yield r'gmaps_or_spl_enabled';
      yield serializers.serialize(
        object.gmapsOrSplEnabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.googleMaps != null) {
      yield r'google_maps';
      yield serializers.serialize(
        object.googleMaps,
        specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
      );
    }
    if (object.isCustomersEmailMandatory != null) {
      yield r'is_customers_email_mandatory';
      yield serializers.serialize(
        object.isCustomersEmailMandatory,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.loginByEmailEnabled != null) {
      yield r'login_by_email_enabled';
      yield serializers.serialize(
        object.loginByEmailEnabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.loginBySmsEnabled != null) {
      yield r'login_by_sms_enabled';
      yield serializers.serialize(
        object.loginBySmsEnabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.loginByWhatsappEnabled != null) {
      yield r'login_by_whatsapp_enabled';
      yield serializers.serialize(
        object.loginByWhatsappEnabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.showLoginAsPopup != null) {
      yield r'show_login_as_popup';
      yield serializers.serialize(
        object.showLoginAsPopup,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.showMarketingConsentCheckboxInLogin != null) {
      yield r'show_marketing_consent_checkbox_in_login';
      yield serializers.serialize(
        object.showMarketingConsentCheckboxInLogin,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.splInAddressEnabled != null) {
      yield r'spl_in_address_enabled';
      yield serializers.serialize(
        object.splInAddressEnabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    CustomerSettings object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CustomerSettingsBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'gmaps_in_address_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.gmapsInAddressEnabled = valueDes;
          break;
        case r'gmaps_in_address_mandatory':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.gmapsInAddressMandatory = valueDes;
          break;
        case r'gmaps_or_spl_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.gmapsOrSplEnabled = valueDes;
          break;
        case r'google_maps':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>?;
          if (valueDes == null) continue;
          result.googleMaps.replace(valueDes);
          break;
        case r'is_customers_email_mandatory':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isCustomersEmailMandatory = valueDes;
          break;
        case r'login_by_email_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.loginByEmailEnabled = valueDes;
          break;
        case r'login_by_sms_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.loginBySmsEnabled = valueDes;
          break;
        case r'login_by_whatsapp_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.loginByWhatsappEnabled = valueDes;
          break;
        case r'show_login_as_popup':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.showLoginAsPopup = valueDes;
          break;
        case r'show_marketing_consent_checkbox_in_login':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.showMarketingConsentCheckboxInLogin = valueDes;
          break;
        case r'spl_in_address_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.splInAddressEnabled = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CustomerSettings deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CustomerSettingsBuilder();
    final serializedList = (serialized as Iterable<Object?>).toList();
    final unhandled = <Object?>[];
    _deserializeProperties(
      serializers,
      serialized,
      specifiedType: specifiedType,
      serializedList: serializedList,
      unhandled: unhandled,
      result: result,
    );
    return result.build();
  }
}

