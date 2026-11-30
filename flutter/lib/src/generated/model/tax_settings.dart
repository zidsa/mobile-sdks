//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:zid_mobile_sdks/src/generated/model/common_models_country.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'tax_settings.g.dart';

/// TaxSettings
///
/// Properties:
/// * [canUseTax] 
/// * [country] 
/// * [id] 
/// * [isCertificateVisible] 
/// * [isShippingFeeIncludedInTax] 
/// * [isTaxIncludedInProductPrice] 
/// * [isTaxNumberVisible] 
/// * [isTaxSelfPaid] 
/// * [settings] 
/// * [taxActivate] 
/// * [taxNumber] 
/// * [taxPercentage] 
/// * [taxPercentageFormatted] 
/// * [taxRegistrationCertificate] 
@BuiltValue()
abstract class TaxSettings implements Built<TaxSettings, TaxSettingsBuilder> {
  @BuiltValueField(wireName: r'can_use_tax')
  bool? get canUseTax;

  @BuiltValueField(wireName: r'country')
  CommonModelsCountry? get country;

  @BuiltValueField(wireName: r'id')
  String? get id;

  @BuiltValueField(wireName: r'is_certificate_visible')
  bool? get isCertificateVisible;

  @BuiltValueField(wireName: r'is_shipping_fee_included_in_tax')
  bool? get isShippingFeeIncludedInTax;

  @BuiltValueField(wireName: r'is_tax_included_in_product_price')
  bool? get isTaxIncludedInProductPrice;

  @BuiltValueField(wireName: r'is_tax_number_visible')
  bool? get isTaxNumberVisible;

  @BuiltValueField(wireName: r'is_tax_self_paid')
  bool? get isTaxSelfPaid;

  @BuiltValueField(wireName: r'settings')
  BuiltMap<String, JsonObject?>? get settings;

  @BuiltValueField(wireName: r'tax_activate')
  bool? get taxActivate;

  @BuiltValueField(wireName: r'tax_number')
  String? get taxNumber;

  @BuiltValueField(wireName: r'tax_percentage')
  num? get taxPercentage;

  @BuiltValueField(wireName: r'tax_percentage_formatted')
  String? get taxPercentageFormatted;

  @BuiltValueField(wireName: r'tax_registration_certificate')
  String? get taxRegistrationCertificate;

  TaxSettings._();

  factory TaxSettings([void updates(TaxSettingsBuilder b)]) = _$TaxSettings;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TaxSettingsBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TaxSettings> get serializer => _$TaxSettingsSerializer();
}

class _$TaxSettingsSerializer implements PrimitiveSerializer<TaxSettings> {
  @override
  final Iterable<Type> types = const [TaxSettings, _$TaxSettings];

  @override
  final String wireName = r'TaxSettings';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TaxSettings object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.canUseTax != null) {
      yield r'can_use_tax';
      yield serializers.serialize(
        object.canUseTax,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.country != null) {
      yield r'country';
      yield serializers.serialize(
        object.country,
        specifiedType: const FullType(CommonModelsCountry),
      );
    }
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.isCertificateVisible != null) {
      yield r'is_certificate_visible';
      yield serializers.serialize(
        object.isCertificateVisible,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.isShippingFeeIncludedInTax != null) {
      yield r'is_shipping_fee_included_in_tax';
      yield serializers.serialize(
        object.isShippingFeeIncludedInTax,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.isTaxIncludedInProductPrice != null) {
      yield r'is_tax_included_in_product_price';
      yield serializers.serialize(
        object.isTaxIncludedInProductPrice,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.isTaxNumberVisible != null) {
      yield r'is_tax_number_visible';
      yield serializers.serialize(
        object.isTaxNumberVisible,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.isTaxSelfPaid != null) {
      yield r'is_tax_self_paid';
      yield serializers.serialize(
        object.isTaxSelfPaid,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.settings != null) {
      yield r'settings';
      yield serializers.serialize(
        object.settings,
        specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
      );
    }
    if (object.taxActivate != null) {
      yield r'tax_activate';
      yield serializers.serialize(
        object.taxActivate,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.taxNumber != null) {
      yield r'tax_number';
      yield serializers.serialize(
        object.taxNumber,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.taxPercentage != null) {
      yield r'tax_percentage';
      yield serializers.serialize(
        object.taxPercentage,
        specifiedType: const FullType.nullable(num),
      );
    }
    yield r'tax_percentage_formatted';
    yield object.taxPercentageFormatted == null ? null : serializers.serialize(
      object.taxPercentageFormatted,
      specifiedType: const FullType.nullable(String),
    );
    if (object.taxRegistrationCertificate != null) {
      yield r'tax_registration_certificate';
      yield serializers.serialize(
        object.taxRegistrationCertificate,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    TaxSettings object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TaxSettingsBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'can_use_tax':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.canUseTax = valueDes;
          break;
        case r'country':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(CommonModelsCountry),
          ) as CommonModelsCountry;
          result.country.replace(valueDes);
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.id = valueDes;
          break;
        case r'is_certificate_visible':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isCertificateVisible = valueDes;
          break;
        case r'is_shipping_fee_included_in_tax':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isShippingFeeIncludedInTax = valueDes;
          break;
        case r'is_tax_included_in_product_price':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isTaxIncludedInProductPrice = valueDes;
          break;
        case r'is_tax_number_visible':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isTaxNumberVisible = valueDes;
          break;
        case r'is_tax_self_paid':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.isTaxSelfPaid = valueDes;
          break;
        case r'settings':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>?;
          if (valueDes == null) continue;
          result.settings.replace(valueDes);
          break;
        case r'tax_activate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.taxActivate = valueDes;
          break;
        case r'tax_number':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.taxNumber = valueDes;
          break;
        case r'tax_percentage':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.taxPercentage = valueDes;
          break;
        case r'tax_percentage_formatted':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.taxPercentageFormatted = valueDes;
          break;
        case r'tax_registration_certificate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.taxRegistrationCertificate = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TaxSettings deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TaxSettingsBuilder();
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

