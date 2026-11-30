//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'products_settings.g.dart';

/// ProductsSettings
///
/// Properties:
/// * [citySelectionRequired] 
/// * [filterByCity] 
/// * [filterByNearestInventory] 
/// * [hasProductsFiltration] 
/// * [isMetafieldsEnabled] 
/// * [lowStockLabelEnabled] 
/// * [lowStockQuantityThreshold] 
/// * [mispayWidgetEnabled] 
/// * [questionsEnabled] 
/// * [reviewsEnabled] 
/// * [showProductVariantsInFeed] 
/// * [tabbyWidgetEnabled] 
/// * [tamaraWidgetEnabled] 
/// * [wishlistEnabled] 
@BuiltValue()
abstract class ProductsSettings implements Built<ProductsSettings, ProductsSettingsBuilder> {
  @BuiltValueField(wireName: r'city_selection_required')
  bool? get citySelectionRequired;

  @BuiltValueField(wireName: r'filter_by_city')
  bool? get filterByCity;

  @BuiltValueField(wireName: r'filter_by_nearest_inventory')
  bool? get filterByNearestInventory;

  @BuiltValueField(wireName: r'has_products_filtration')
  bool? get hasProductsFiltration;

  @BuiltValueField(wireName: r'is_metafields_enabled')
  bool? get isMetafieldsEnabled;

  @BuiltValueField(wireName: r'low_stock_label_enabled')
  bool? get lowStockLabelEnabled;

  @BuiltValueField(wireName: r'low_stock_quantity_threshold')
  int? get lowStockQuantityThreshold;

  @BuiltValueField(wireName: r'mispay_widget_enabled')
  bool? get mispayWidgetEnabled;

  @BuiltValueField(wireName: r'questions_enabled')
  bool? get questionsEnabled;

  @BuiltValueField(wireName: r'reviews_enabled')
  bool? get reviewsEnabled;

  @BuiltValueField(wireName: r'show_product_variants_in_feed')
  bool? get showProductVariantsInFeed;

  @BuiltValueField(wireName: r'tabby_widget_enabled')
  bool? get tabbyWidgetEnabled;

  @BuiltValueField(wireName: r'tamara_widget_enabled')
  bool? get tamaraWidgetEnabled;

  @BuiltValueField(wireName: r'wishlist_enabled')
  bool? get wishlistEnabled;

  ProductsSettings._();

  factory ProductsSettings([void updates(ProductsSettingsBuilder b)]) = _$ProductsSettings;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ProductsSettingsBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ProductsSettings> get serializer => _$ProductsSettingsSerializer();
}

class _$ProductsSettingsSerializer implements PrimitiveSerializer<ProductsSettings> {
  @override
  final Iterable<Type> types = const [ProductsSettings, _$ProductsSettings];

  @override
  final String wireName = r'ProductsSettings';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ProductsSettings object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.citySelectionRequired != null) {
      yield r'city_selection_required';
      yield serializers.serialize(
        object.citySelectionRequired,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.filterByCity != null) {
      yield r'filter_by_city';
      yield serializers.serialize(
        object.filterByCity,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.filterByNearestInventory != null) {
      yield r'filter_by_nearest_inventory';
      yield serializers.serialize(
        object.filterByNearestInventory,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.hasProductsFiltration != null) {
      yield r'has_products_filtration';
      yield serializers.serialize(
        object.hasProductsFiltration,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.isMetafieldsEnabled != null) {
      yield r'is_metafields_enabled';
      yield serializers.serialize(
        object.isMetafieldsEnabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.lowStockLabelEnabled != null) {
      yield r'low_stock_label_enabled';
      yield serializers.serialize(
        object.lowStockLabelEnabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.lowStockQuantityThreshold != null) {
      yield r'low_stock_quantity_threshold';
      yield serializers.serialize(
        object.lowStockQuantityThreshold,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.mispayWidgetEnabled != null) {
      yield r'mispay_widget_enabled';
      yield serializers.serialize(
        object.mispayWidgetEnabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.questionsEnabled != null) {
      yield r'questions_enabled';
      yield serializers.serialize(
        object.questionsEnabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.reviewsEnabled != null) {
      yield r'reviews_enabled';
      yield serializers.serialize(
        object.reviewsEnabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.showProductVariantsInFeed != null) {
      yield r'show_product_variants_in_feed';
      yield serializers.serialize(
        object.showProductVariantsInFeed,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.tabbyWidgetEnabled != null) {
      yield r'tabby_widget_enabled';
      yield serializers.serialize(
        object.tabbyWidgetEnabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.tamaraWidgetEnabled != null) {
      yield r'tamara_widget_enabled';
      yield serializers.serialize(
        object.tamaraWidgetEnabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.wishlistEnabled != null) {
      yield r'wishlist_enabled';
      yield serializers.serialize(
        object.wishlistEnabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ProductsSettings object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ProductsSettingsBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'city_selection_required':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.citySelectionRequired = valueDes;
          break;
        case r'filter_by_city':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.filterByCity = valueDes;
          break;
        case r'filter_by_nearest_inventory':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.filterByNearestInventory = valueDes;
          break;
        case r'has_products_filtration':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.hasProductsFiltration = valueDes;
          break;
        case r'is_metafields_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isMetafieldsEnabled = valueDes;
          break;
        case r'low_stock_label_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.lowStockLabelEnabled = valueDes;
          break;
        case r'low_stock_quantity_threshold':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.lowStockQuantityThreshold = valueDes;
          break;
        case r'mispay_widget_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.mispayWidgetEnabled = valueDes;
          break;
        case r'questions_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.questionsEnabled = valueDes;
          break;
        case r'reviews_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.reviewsEnabled = valueDes;
          break;
        case r'show_product_variants_in_feed':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.showProductVariantsInFeed = valueDes;
          break;
        case r'tabby_widget_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.tabbyWidgetEnabled = valueDes;
          break;
        case r'tamara_widget_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.tamaraWidgetEnabled = valueDes;
          break;
        case r'wishlist_enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.wishlistEnabled = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ProductsSettings deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ProductsSettingsBuilder();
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

