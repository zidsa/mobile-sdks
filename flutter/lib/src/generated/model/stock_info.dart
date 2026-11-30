//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/location_info.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'stock_info.g.dart';

/// StockInfo
///
/// Properties:
/// * [availableQuantity] 
/// * [id] 
/// * [isAvailable] 
/// * [isInfinite] 
/// * [location] 
@BuiltValue()
abstract class StockInfo implements Built<StockInfo, StockInfoBuilder> {
  @BuiltValueField(wireName: r'available_quantity')
  int? get availableQuantity;

  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'is_available')
  bool get isAvailable;

  @BuiltValueField(wireName: r'is_infinite')
  bool get isInfinite;

  @BuiltValueField(wireName: r'location')
  LocationInfo get location;

  StockInfo._();

  factory StockInfo([void updates(StockInfoBuilder b)]) = _$StockInfo;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(StockInfoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<StockInfo> get serializer => _$StockInfoSerializer();
}

class _$StockInfoSerializer implements PrimitiveSerializer<StockInfo> {
  @override
  final Iterable<Type> types = const [StockInfo, _$StockInfo];

  @override
  final String wireName = r'StockInfo';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    StockInfo object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.availableQuantity != null) {
      yield r'available_quantity';
      yield serializers.serialize(
        object.availableQuantity,
        specifiedType: const FullType.nullable(int),
      );
    }
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'is_available';
    yield serializers.serialize(
      object.isAvailable,
      specifiedType: const FullType(bool),
    );
    yield r'is_infinite';
    yield serializers.serialize(
      object.isInfinite,
      specifiedType: const FullType(bool),
    );
    yield r'location';
    yield serializers.serialize(
      object.location,
      specifiedType: const FullType(LocationInfo),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    StockInfo object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required StockInfoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'available_quantity':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.availableQuantity = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'is_available':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isAvailable = valueDes;
          break;
        case r'is_infinite':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isInfinite = valueDes;
          break;
        case r'location':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(LocationInfo),
          ) as LocationInfo;
          result.location.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  StockInfo deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = StockInfoBuilder();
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

