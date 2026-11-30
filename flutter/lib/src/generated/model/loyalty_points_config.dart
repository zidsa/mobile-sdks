//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'loyalty_points_config.g.dart';

/// Money-to-points conversion for a ``loyalty_points`` reward.  Mirrors ``LoyaltyPointsConfigSchema`` from the extension-backend. ``inherit`` resolves the store's loyalty cashback rule at issuance time, so ``points_rewarded``/``amount_to_spend`` are only set for ``custom``.
///
/// Properties:
/// * [amountToSpend] 
/// * [mode] 
/// * [pointsRewarded] 
@BuiltValue()
abstract class LoyaltyPointsConfig implements Built<LoyaltyPointsConfig, LoyaltyPointsConfigBuilder> {
  @BuiltValueField(wireName: r'amount_to_spend')
  String? get amountToSpend;

  @BuiltValueField(wireName: r'mode')
  LoyaltyPointsConfigModeEnum? get mode;
  // enum modeEnum {  inherit,  custom,  };

  @BuiltValueField(wireName: r'points_rewarded')
  int? get pointsRewarded;

  LoyaltyPointsConfig._();

  factory LoyaltyPointsConfig([void updates(LoyaltyPointsConfigBuilder b)]) = _$LoyaltyPointsConfig;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(LoyaltyPointsConfigBuilder b) => b
      ..mode = LoyaltyPointsConfigModeEnum.valueOf('inherit');

  @BuiltValueSerializer(custom: true)
  static Serializer<LoyaltyPointsConfig> get serializer => _$LoyaltyPointsConfigSerializer();
}

class _$LoyaltyPointsConfigSerializer implements PrimitiveSerializer<LoyaltyPointsConfig> {
  @override
  final Iterable<Type> types = const [LoyaltyPointsConfig, _$LoyaltyPointsConfig];

  @override
  final String wireName = r'LoyaltyPointsConfig';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    LoyaltyPointsConfig object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.amountToSpend != null) {
      yield r'amount_to_spend';
      yield serializers.serialize(
        object.amountToSpend,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.mode != null) {
      yield r'mode';
      yield serializers.serialize(
        object.mode,
        specifiedType: const FullType(LoyaltyPointsConfigModeEnum),
      );
    }
    if (object.pointsRewarded != null) {
      yield r'points_rewarded';
      yield serializers.serialize(
        object.pointsRewarded,
        specifiedType: const FullType.nullable(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    LoyaltyPointsConfig object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required LoyaltyPointsConfigBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'amount_to_spend':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.amountToSpend = valueDes;
          break;
        case r'mode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(LoyaltyPointsConfigModeEnum),
          ) as LoyaltyPointsConfigModeEnum;
          result.mode = valueDes;
          break;
        case r'points_rewarded':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.pointsRewarded = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  LoyaltyPointsConfig deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = LoyaltyPointsConfigBuilder();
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

class LoyaltyPointsConfigModeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'inherit')
  static const LoyaltyPointsConfigModeEnum inherit = _$loyaltyPointsConfigModeEnum_inherit;
  @BuiltValueEnumConst(wireName: r'custom')
  static const LoyaltyPointsConfigModeEnum custom = _$loyaltyPointsConfigModeEnum_custom;

  static Serializer<LoyaltyPointsConfigModeEnum> get serializer => _$loyaltyPointsConfigModeEnumSerializer;

  const LoyaltyPointsConfigModeEnum._(String name): super(name);

  static BuiltSet<LoyaltyPointsConfigModeEnum> get values => _$loyaltyPointsConfigModeEnumValues;
  static LoyaltyPointsConfigModeEnum valueOf(String name) => _$loyaltyPointsConfigModeEnumValueOf(name);
}

