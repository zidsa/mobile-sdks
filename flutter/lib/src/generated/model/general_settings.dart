//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:zid_mobile_sdks/src/generated/model/storefront_models_availability.dart';
import 'package:zid_mobile_sdks/src/generated/model/storefront_models_city.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'general_settings.g.dart';

/// GeneralSettings
///
/// Properties:
/// * [availability] 
/// * [businessAddress] 
/// * [canUseCustomCss] 
/// * [canUseCustomJs] 
/// * [canUseCustomRobots] 
/// * [canUseSitemap] 
/// * [commercialRegistrationNumber] 
/// * [currency] 
/// * [defaultShippingDestination] 
/// * [googleFirstPartyTracking] 
/// * [mazeed] 
/// * [mobileAppTab] 
/// * [oneSignal] 
/// * [shippingDestination] 
/// * [taxSettings] 
/// * [urlRedirectsEnabled] 
@BuiltValue()
abstract class GeneralSettings implements Built<GeneralSettings, GeneralSettingsBuilder> {
  @BuiltValueField(wireName: r'availability')
  StorefrontModelsAvailability? get availability;

  @BuiltValueField(wireName: r'business_address')
  JsonObject? get businessAddress;

  @BuiltValueField(wireName: r'can_use_custom_css')
  bool? get canUseCustomCss;

  @BuiltValueField(wireName: r'can_use_custom_js')
  bool? get canUseCustomJs;

  @BuiltValueField(wireName: r'can_use_custom_robots')
  bool? get canUseCustomRobots;

  @BuiltValueField(wireName: r'can_use_sitemap')
  bool? get canUseSitemap;

  @BuiltValueField(wireName: r'commercial_registration_number')
  String? get commercialRegistrationNumber;

  @BuiltValueField(wireName: r'currency')
  JsonObject? get currency;

  @BuiltValueField(wireName: r'default_shipping_destination')
  StorefrontModelsCity? get defaultShippingDestination;

  @BuiltValueField(wireName: r'google_first_party_tracking')
  bool? get googleFirstPartyTracking;

  @BuiltValueField(wireName: r'mazeed')
  JsonObject? get mazeed;

  @BuiltValueField(wireName: r'mobile_app_tab')
  JsonObject? get mobileAppTab;

  @BuiltValueField(wireName: r'one_signal')
  BuiltMap<String, JsonObject?>? get oneSignal;

  @BuiltValueField(wireName: r'shipping_destination')
  StorefrontModelsCity? get shippingDestination;

  @BuiltValueField(wireName: r'tax_settings')
  JsonObject? get taxSettings;

  @BuiltValueField(wireName: r'url_redirects_enabled')
  bool? get urlRedirectsEnabled;

  GeneralSettings._();

  factory GeneralSettings([void updates(GeneralSettingsBuilder b)]) = _$GeneralSettings;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(GeneralSettingsBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<GeneralSettings> get serializer => _$GeneralSettingsSerializer();
}

class _$GeneralSettingsSerializer implements PrimitiveSerializer<GeneralSettings> {
  @override
  final Iterable<Type> types = const [GeneralSettings, _$GeneralSettings];

  @override
  final String wireName = r'GeneralSettings';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    GeneralSettings object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.availability != null) {
      yield r'availability';
      yield serializers.serialize(
        object.availability,
        specifiedType: const FullType(StorefrontModelsAvailability),
      );
    }
    if (object.businessAddress != null) {
      yield r'business_address';
      yield serializers.serialize(
        object.businessAddress,
        specifiedType: const FullType.nullable(JsonObject),
      );
    }
    if (object.canUseCustomCss != null) {
      yield r'can_use_custom_css';
      yield serializers.serialize(
        object.canUseCustomCss,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.canUseCustomJs != null) {
      yield r'can_use_custom_js';
      yield serializers.serialize(
        object.canUseCustomJs,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.canUseCustomRobots != null) {
      yield r'can_use_custom_robots';
      yield serializers.serialize(
        object.canUseCustomRobots,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.canUseSitemap != null) {
      yield r'can_use_sitemap';
      yield serializers.serialize(
        object.canUseSitemap,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.commercialRegistrationNumber != null) {
      yield r'commercial_registration_number';
      yield serializers.serialize(
        object.commercialRegistrationNumber,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'currency';
    yield object.currency == null ? null : serializers.serialize(
      object.currency,
      specifiedType: const FullType.nullable(JsonObject),
    );
    if (object.defaultShippingDestination != null) {
      yield r'default_shipping_destination';
      yield serializers.serialize(
        object.defaultShippingDestination,
        specifiedType: const FullType(StorefrontModelsCity),
      );
    }
    if (object.googleFirstPartyTracking != null) {
      yield r'google_first_party_tracking';
      yield serializers.serialize(
        object.googleFirstPartyTracking,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.mazeed != null) {
      yield r'mazeed';
      yield serializers.serialize(
        object.mazeed,
        specifiedType: const FullType.nullable(JsonObject),
      );
    }
    if (object.mobileAppTab != null) {
      yield r'mobile_app_tab';
      yield serializers.serialize(
        object.mobileAppTab,
        specifiedType: const FullType.nullable(JsonObject),
      );
    }
    if (object.oneSignal != null) {
      yield r'one_signal';
      yield serializers.serialize(
        object.oneSignal,
        specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
      );
    }
    if (object.shippingDestination != null) {
      yield r'shipping_destination';
      yield serializers.serialize(
        object.shippingDestination,
        specifiedType: const FullType(StorefrontModelsCity),
      );
    }
    if (object.taxSettings != null) {
      yield r'tax_settings';
      yield serializers.serialize(
        object.taxSettings,
        specifiedType: const FullType.nullable(JsonObject),
      );
    }
    if (object.urlRedirectsEnabled != null) {
      yield r'url_redirects_enabled';
      yield serializers.serialize(
        object.urlRedirectsEnabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    GeneralSettings object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required GeneralSettingsBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'availability':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(StorefrontModelsAvailability),
          ) as StorefrontModelsAvailability;
          result.availability.replace(valueDes);
          break;
        case r'business_address':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
          result.businessAddress = valueDes;
          break;
        case r'can_use_custom_css':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.canUseCustomCss = valueDes;
          break;
        case r'can_use_custom_js':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.canUseCustomJs = valueDes;
          break;
        case r'can_use_custom_robots':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.canUseCustomRobots = valueDes;
          break;
        case r'can_use_sitemap':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.canUseSitemap = valueDes;
          break;
        case r'commercial_registration_number':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.commercialRegistrationNumber = valueDes;
          break;
        case r'currency':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
          result.currency = valueDes;
          break;
        case r'default_shipping_destination':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(StorefrontModelsCity),
          ) as StorefrontModelsCity;
          result.defaultShippingDestination.replace(valueDes);
          break;
        case r'google_first_party_tracking':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.googleFirstPartyTracking = valueDes;
          break;
        case r'mazeed':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
          result.mazeed = valueDes;
          break;
        case r'mobile_app_tab':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
          result.mobileAppTab = valueDes;
          break;
        case r'one_signal':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>?;
          if (valueDes == null) continue;
          result.oneSignal.replace(valueDes);
          break;
        case r'shipping_destination':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(StorefrontModelsCity),
          ) as StorefrontModelsCity;
          result.shippingDestination.replace(valueDes);
          break;
        case r'tax_settings':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
          result.taxSettings = valueDes;
          break;
        case r'url_redirects_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.urlRedirectsEnabled = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  GeneralSettings deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GeneralSettingsBuilder();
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

