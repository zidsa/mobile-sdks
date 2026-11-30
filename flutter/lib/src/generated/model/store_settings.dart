//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/branding.dart';
import 'package:zid_mobile_sdks/src/generated/model/products_settings.dart';
import 'package:zid_mobile_sdks/src/generated/model/brands_settings.dart';
import 'package:zid_mobile_sdks/src/generated/model/seo_pages.dart';
import 'package:zid_mobile_sdks/src/generated/model/customer_settings.dart';
import 'package:zid_mobile_sdks/src/generated/model/blog_settings.dart';
import 'package:zid_mobile_sdks/src/generated/model/app_script.dart';
import 'package:zid_mobile_sdks/src/generated/model/contact.dart';
import 'package:zid_mobile_sdks/src/generated/model/general_settings.dart';
import 'package:zid_mobile_sdks/src/generated/model/zone_settings.dart';
import 'package:zid_mobile_sdks/src/generated/model/product_landing_pages_settings.dart';
import 'package:zid_mobile_sdks/src/generated/model/shipping_badge_setting.dart';
import 'package:built_collection/built_collection.dart';
import 'package:zid_mobile_sdks/src/generated/model/announcement_bar.dart';
import 'package:zid_mobile_sdks/src/generated/model/checkout_settings.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'store_settings.g.dart';

/// StoreSettings
///
/// Properties:
/// * [aboutUs] 
/// * [announcementBar] 
/// * [appScriptsBundle] 
/// * [badges] 
/// * [blog] 
/// * [branding] 
/// * [brands] 
/// * [cacheTimestamp] 
/// * [checkout] 
/// * [contact] 
/// * [customers] 
/// * [externalScripts] 
/// * [general] 
/// * [hasCapi] 
/// * [menus] 
/// * [policies] 
/// * [productLandingPages] 
/// * [products] 
/// * [seoPages] 
/// * [zones] 
@BuiltValue()
abstract class StoreSettings implements Built<StoreSettings, StoreSettingsBuilder> {
  @BuiltValueField(wireName: r'about_us')
  JsonObject? get aboutUs;

  @BuiltValueField(wireName: r'announcement_bar')
  AnnouncementBar? get announcementBar;

  @BuiltValueField(wireName: r'app_scripts_bundle')
  BuiltMap<String, JsonObject?>? get appScriptsBundle;

  @BuiltValueField(wireName: r'badges')
  BuiltList<ShippingBadgeSetting>? get badges;

  @BuiltValueField(wireName: r'blog')
  BlogSettings? get blog;

  @BuiltValueField(wireName: r'branding')
  Branding get branding;

  @BuiltValueField(wireName: r'brands')
  BrandsSettings? get brands;

  @BuiltValueField(wireName: r'cache_timestamp')
  JsonObject? get cacheTimestamp;

  @BuiltValueField(wireName: r'checkout')
  CheckoutSettings get checkout;

  @BuiltValueField(wireName: r'contact')
  Contact get contact;

  @BuiltValueField(wireName: r'customers')
  CustomerSettings get customers;

  @BuiltValueField(wireName: r'external_scripts')
  BuiltList<AppScript>? get externalScripts;

  @BuiltValueField(wireName: r'general')
  GeneralSettings get general;

  @BuiltValueField(wireName: r'has_capi')
  bool get hasCapi;

  @BuiltValueField(wireName: r'menus')
  JsonObject? get menus;

  @BuiltValueField(wireName: r'policies')
  JsonObject? get policies;

  @BuiltValueField(wireName: r'product_landing_pages')
  ProductLandingPagesSettings? get productLandingPages;

  @BuiltValueField(wireName: r'products')
  ProductsSettings get products;

  @BuiltValueField(wireName: r'seo_pages')
  SeoPages? get seoPages;

  @BuiltValueField(wireName: r'zones')
  ZoneSettings? get zones;

  StoreSettings._();

  factory StoreSettings([void updates(StoreSettingsBuilder b)]) = _$StoreSettings;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(StoreSettingsBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<StoreSettings> get serializer => _$StoreSettingsSerializer();
}

class _$StoreSettingsSerializer implements PrimitiveSerializer<StoreSettings> {
  @override
  final Iterable<Type> types = const [StoreSettings, _$StoreSettings];

  @override
  final String wireName = r'StoreSettings';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    StoreSettings object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.aboutUs != null) {
      yield r'about_us';
      yield serializers.serialize(
        object.aboutUs,
        specifiedType: const FullType.nullable(JsonObject),
      );
    }
    if (object.announcementBar != null) {
      yield r'announcement_bar';
      yield serializers.serialize(
        object.announcementBar,
        specifiedType: const FullType(AnnouncementBar),
      );
    }
    if (object.appScriptsBundle != null) {
      yield r'app_scripts_bundle';
      yield serializers.serialize(
        object.appScriptsBundle,
        specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
      );
    }
    if (object.badges != null) {
      yield r'badges';
      yield serializers.serialize(
        object.badges,
        specifiedType: const FullType(BuiltList, [FullType(ShippingBadgeSetting)]),
      );
    }
    if (object.blog != null) {
      yield r'blog';
      yield serializers.serialize(
        object.blog,
        specifiedType: const FullType(BlogSettings),
      );
    }
    yield r'branding';
    yield serializers.serialize(
      object.branding,
      specifiedType: const FullType(Branding),
    );
    if (object.brands != null) {
      yield r'brands';
      yield serializers.serialize(
        object.brands,
        specifiedType: const FullType(BrandsSettings),
      );
    }
    if (object.cacheTimestamp != null) {
      yield r'cache_timestamp';
      yield serializers.serialize(
        object.cacheTimestamp,
        specifiedType: const FullType.nullable(JsonObject),
      );
    }
    yield r'checkout';
    yield serializers.serialize(
      object.checkout,
      specifiedType: const FullType(CheckoutSettings),
    );
    yield r'contact';
    yield serializers.serialize(
      object.contact,
      specifiedType: const FullType(Contact),
    );
    yield r'customers';
    yield serializers.serialize(
      object.customers,
      specifiedType: const FullType(CustomerSettings),
    );
    if (object.externalScripts != null) {
      yield r'external_scripts';
      yield serializers.serialize(
        object.externalScripts,
        specifiedType: const FullType.nullable(BuiltList, [FullType(AppScript)]),
      );
    }
    yield r'general';
    yield serializers.serialize(
      object.general,
      specifiedType: const FullType(GeneralSettings),
    );
    yield r'has_capi';
    yield serializers.serialize(
      object.hasCapi,
      specifiedType: const FullType(bool),
    );
    if (object.menus != null) {
      yield r'menus';
      yield serializers.serialize(
        object.menus,
        specifiedType: const FullType.nullable(JsonObject),
      );
    }
    if (object.policies != null) {
      yield r'policies';
      yield serializers.serialize(
        object.policies,
        specifiedType: const FullType.nullable(JsonObject),
      );
    }
    if (object.productLandingPages != null) {
      yield r'product_landing_pages';
      yield serializers.serialize(
        object.productLandingPages,
        specifiedType: const FullType(ProductLandingPagesSettings),
      );
    }
    yield r'products';
    yield serializers.serialize(
      object.products,
      specifiedType: const FullType(ProductsSettings),
    );
    if (object.seoPages != null) {
      yield r'seo_pages';
      yield serializers.serialize(
        object.seoPages,
        specifiedType: const FullType(SeoPages),
      );
    }
    if (object.zones != null) {
      yield r'zones';
      yield serializers.serialize(
        object.zones,
        specifiedType: const FullType(ZoneSettings),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    StoreSettings object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required StoreSettingsBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'about_us':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
          result.aboutUs = valueDes;
          break;
        case r'announcement_bar':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(AnnouncementBar),
          ) as AnnouncementBar;
          result.announcementBar.replace(valueDes);
          break;
        case r'app_scripts_bundle':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>?;
          if (valueDes == null) continue;
          result.appScriptsBundle.replace(valueDes);
          break;
        case r'badges':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(ShippingBadgeSetting)]),
          ) as BuiltList<ShippingBadgeSetting>;
          result.badges.replace(valueDes);
          break;
        case r'blog':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BlogSettings),
          ) as BlogSettings;
          result.blog.replace(valueDes);
          break;
        case r'branding':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Branding),
          ) as Branding;
          result.branding.replace(valueDes);
          break;
        case r'brands':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BrandsSettings),
          ) as BrandsSettings;
          result.brands.replace(valueDes);
          break;
        case r'cache_timestamp':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
          result.cacheTimestamp = valueDes;
          break;
        case r'checkout':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(CheckoutSettings),
          ) as CheckoutSettings;
          result.checkout.replace(valueDes);
          break;
        case r'contact':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Contact),
          ) as Contact;
          result.contact.replace(valueDes);
          break;
        case r'customers':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(CustomerSettings),
          ) as CustomerSettings;
          result.customers.replace(valueDes);
          break;
        case r'external_scripts':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(AppScript)]),
          ) as BuiltList<AppScript>?;
          if (valueDes == null) continue;
          result.externalScripts.replace(valueDes);
          break;
        case r'general':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(GeneralSettings),
          ) as GeneralSettings;
          result.general.replace(valueDes);
          break;
        case r'has_capi':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.hasCapi = valueDes;
          break;
        case r'menus':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
          result.menus = valueDes;
          break;
        case r'policies':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
          result.policies = valueDes;
          break;
        case r'product_landing_pages':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ProductLandingPagesSettings),
          ) as ProductLandingPagesSettings;
          result.productLandingPages.replace(valueDes);
          break;
        case r'products':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ProductsSettings),
          ) as ProductsSettings;
          result.products.replace(valueDes);
          break;
        case r'seo_pages':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SeoPages),
          ) as SeoPages;
          result.seoPages.replace(valueDes);
          break;
        case r'zones':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ZoneSettings),
          ) as ZoneSettings;
          result.zones.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  StoreSettings deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = StoreSettingsBuilder();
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

