//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/store_colors.dart';
import 'package:zid_mobile_sdks/src/generated/model/seo.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'branding.g.dart';

/// Branding
///
/// Properties:
/// * [colors] 
/// * [copyrights] 
/// * [cover] 
/// * [description] 
/// * [icon] 
/// * [logo] 
/// * [mobileAppLogo] 
/// * [seo] 
@BuiltValue()
abstract class Branding implements Built<Branding, BrandingBuilder> {
  @BuiltValueField(wireName: r'colors')
  StoreColors get colors;

  @BuiltValueField(wireName: r'copyrights')
  String? get copyrights;

  @BuiltValueField(wireName: r'cover')
  String? get cover;

  @BuiltValueField(wireName: r'description')
  String? get description;

  @BuiltValueField(wireName: r'icon')
  String? get icon;

  @BuiltValueField(wireName: r'logo')
  String? get logo;

  @BuiltValueField(wireName: r'mobile_app_logo')
  String? get mobileAppLogo;

  @BuiltValueField(wireName: r'seo')
  SEO? get seo;

  Branding._();

  factory Branding([void updates(BrandingBuilder b)]) = _$Branding;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BrandingBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<Branding> get serializer => _$BrandingSerializer();
}

class _$BrandingSerializer implements PrimitiveSerializer<Branding> {
  @override
  final Iterable<Type> types = const [Branding, _$Branding];

  @override
  final String wireName = r'Branding';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    Branding object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'colors';
    yield serializers.serialize(
      object.colors,
      specifiedType: const FullType(StoreColors),
    );
    if (object.copyrights != null) {
      yield r'copyrights';
      yield serializers.serialize(
        object.copyrights,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.cover != null) {
      yield r'cover';
      yield serializers.serialize(
        object.cover,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.description != null) {
      yield r'description';
      yield serializers.serialize(
        object.description,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.icon != null) {
      yield r'icon';
      yield serializers.serialize(
        object.icon,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.logo != null) {
      yield r'logo';
      yield serializers.serialize(
        object.logo,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.mobileAppLogo != null) {
      yield r'mobile_app_logo';
      yield serializers.serialize(
        object.mobileAppLogo,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.seo != null) {
      yield r'seo';
      yield serializers.serialize(
        object.seo,
        specifiedType: const FullType(SEO),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    Branding object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BrandingBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'colors':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(StoreColors),
          ) as StoreColors;
          result.colors.replace(valueDes);
          break;
        case r'copyrights':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.copyrights = valueDes;
          break;
        case r'cover':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.cover = valueDes;
          break;
        case r'description':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.description = valueDes;
          break;
        case r'icon':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.icon = valueDes;
          break;
        case r'logo':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.logo = valueDes;
          break;
        case r'mobile_app_logo':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.mobileAppLogo = valueDes;
          break;
        case r'seo':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SEO),
          ) as SEO;
          result.seo.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  Branding deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BrandingBuilder();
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

