//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'zone_context.g.dart';

/// ZoneContext
///
/// Properties:
/// * [coverageState] 
/// * [locationIds] 
/// * [pickupOnlyLocationIds] 
/// * [quickDeliveryLocationIds] 
@BuiltValue()
abstract class ZoneContext implements Built<ZoneContext, ZoneContextBuilder> {
  @BuiltValueField(wireName: r'coverage_state')
  ZoneContextCoverageStateEnum get coverageState;
  // enum coverageStateEnum {  in_coverage,  out_of_coverage,  resolution_failed,  };

  @BuiltValueField(wireName: r'location_ids')
  BuiltList<String>? get locationIds;

  @BuiltValueField(wireName: r'pickup_only_location_ids')
  BuiltList<String>? get pickupOnlyLocationIds;

  @BuiltValueField(wireName: r'quick_delivery_location_ids')
  BuiltList<String>? get quickDeliveryLocationIds;

  ZoneContext._();

  factory ZoneContext([void updates(ZoneContextBuilder b)]) = _$ZoneContext;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ZoneContextBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ZoneContext> get serializer => _$ZoneContextSerializer();
}

class _$ZoneContextSerializer implements PrimitiveSerializer<ZoneContext> {
  @override
  final Iterable<Type> types = const [ZoneContext, _$ZoneContext];

  @override
  final String wireName = r'ZoneContext';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ZoneContext object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'coverage_state';
    yield serializers.serialize(
      object.coverageState,
      specifiedType: const FullType(ZoneContextCoverageStateEnum),
    );
    if (object.locationIds != null) {
      yield r'location_ids';
      yield serializers.serialize(
        object.locationIds,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.pickupOnlyLocationIds != null) {
      yield r'pickup_only_location_ids';
      yield serializers.serialize(
        object.pickupOnlyLocationIds,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.quickDeliveryLocationIds != null) {
      yield r'quick_delivery_location_ids';
      yield serializers.serialize(
        object.quickDeliveryLocationIds,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ZoneContext object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ZoneContextBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'coverage_state':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ZoneContextCoverageStateEnum),
          ) as ZoneContextCoverageStateEnum;
          result.coverageState = valueDes;
          break;
        case r'location_ids':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.locationIds.replace(valueDes);
          break;
        case r'pickup_only_location_ids':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.pickupOnlyLocationIds.replace(valueDes);
          break;
        case r'quick_delivery_location_ids':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.quickDeliveryLocationIds.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ZoneContext deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ZoneContextBuilder();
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

class ZoneContextCoverageStateEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'in_coverage')
  static const ZoneContextCoverageStateEnum inCoverage = _$zoneContextCoverageStateEnum_inCoverage;
  @BuiltValueEnumConst(wireName: r'out_of_coverage')
  static const ZoneContextCoverageStateEnum outOfCoverage = _$zoneContextCoverageStateEnum_outOfCoverage;
  @BuiltValueEnumConst(wireName: r'resolution_failed')
  static const ZoneContextCoverageStateEnum resolutionFailed = _$zoneContextCoverageStateEnum_resolutionFailed;

  static Serializer<ZoneContextCoverageStateEnum> get serializer => _$zoneContextCoverageStateEnumSerializer;

  const ZoneContextCoverageStateEnum._(String name): super(name);

  static BuiltSet<ZoneContextCoverageStateEnum> get values => _$zoneContextCoverageStateEnumValues;
  static ZoneContextCoverageStateEnum valueOf(String name) => _$zoneContextCoverageStateEnumValueOf(name);
}

