//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/selected_option.dart';
import 'package:zid_mobile_sdks/src/generated/model/ucp_models_catalog_availability.dart';
import 'package:zid_mobile_sdks/src/generated/model/description.dart';
import 'package:built_collection/built_collection.dart';
import 'package:zid_mobile_sdks/src/generated/model/price.dart';
import 'package:zid_mobile_sdks/src/generated/model/input_correlation.dart';
import 'package:zid_mobile_sdks/src/generated/model/media.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'variant.g.dart';

/// Variant
///
/// Properties:
/// * [availability] 
/// * [description] 
/// * [id] 
/// * [inputs] 
/// * [listPrice] 
/// * [media] 
/// * [options] 
/// * [price] 
/// * [sku] 
/// * [title] 
@BuiltValue()
abstract class Variant implements Built<Variant, VariantBuilder> {
  @BuiltValueField(wireName: r'availability')
  UcpModelsCatalogAvailability get availability;

  @BuiltValueField(wireName: r'description')
  Description get description;

  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'inputs')
  BuiltList<InputCorrelation>? get inputs;

  @BuiltValueField(wireName: r'list_price')
  Price? get listPrice;

  @BuiltValueField(wireName: r'media')
  BuiltList<Media>? get media;

  @BuiltValueField(wireName: r'options')
  BuiltList<SelectedOption>? get options;

  @BuiltValueField(wireName: r'price')
  Price get price;

  @BuiltValueField(wireName: r'sku')
  String? get sku;

  @BuiltValueField(wireName: r'title')
  String get title;

  Variant._();

  factory Variant([void updates(VariantBuilder b)]) = _$Variant;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(VariantBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<Variant> get serializer => _$VariantSerializer();
}

class _$VariantSerializer implements PrimitiveSerializer<Variant> {
  @override
  final Iterable<Type> types = const [Variant, _$Variant];

  @override
  final String wireName = r'Variant';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    Variant object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'availability';
    yield serializers.serialize(
      object.availability,
      specifiedType: const FullType(UcpModelsCatalogAvailability),
    );
    yield r'description';
    yield serializers.serialize(
      object.description,
      specifiedType: const FullType(Description),
    );
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    if (object.inputs != null) {
      yield r'inputs';
      yield serializers.serialize(
        object.inputs,
        specifiedType: const FullType.nullable(BuiltList, [FullType(InputCorrelation)]),
      );
    }
    if (object.listPrice != null) {
      yield r'list_price';
      yield serializers.serialize(
        object.listPrice,
        specifiedType: const FullType(Price),
      );
    }
    if (object.media != null) {
      yield r'media';
      yield serializers.serialize(
        object.media,
        specifiedType: const FullType.nullable(BuiltList, [FullType(Media)]),
      );
    }
    if (object.options != null) {
      yield r'options';
      yield serializers.serialize(
        object.options,
        specifiedType: const FullType.nullable(BuiltList, [FullType(SelectedOption)]),
      );
    }
    yield r'price';
    yield serializers.serialize(
      object.price,
      specifiedType: const FullType(Price),
    );
    if (object.sku != null) {
      yield r'sku';
      yield serializers.serialize(
        object.sku,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'title';
    yield serializers.serialize(
      object.title,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    Variant object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required VariantBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'availability':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(UcpModelsCatalogAvailability),
          ) as UcpModelsCatalogAvailability;
          result.availability.replace(valueDes);
          break;
        case r'description':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Description),
          ) as Description;
          result.description.replace(valueDes);
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'inputs':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(InputCorrelation)]),
          ) as BuiltList<InputCorrelation>?;
          if (valueDes == null) continue;
          result.inputs.replace(valueDes);
          break;
        case r'list_price':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Price),
          ) as Price;
          result.listPrice.replace(valueDes);
          break;
        case r'media':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(Media)]),
          ) as BuiltList<Media>?;
          if (valueDes == null) continue;
          result.media.replace(valueDes);
          break;
        case r'options':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(SelectedOption)]),
          ) as BuiltList<SelectedOption>?;
          if (valueDes == null) continue;
          result.options.replace(valueDes);
          break;
        case r'price':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Price),
          ) as Price;
          result.price.replace(valueDes);
          break;
        case r'sku':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.sku = valueDes;
          break;
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.title = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  Variant deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = VariantBuilder();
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

