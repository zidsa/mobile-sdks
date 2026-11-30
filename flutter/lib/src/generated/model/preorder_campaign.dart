//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/preorder_slot.dart';
import 'package:zid_mobile_sdks/src/generated/model/preorder_stock_behavior.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'preorder_campaign.g.dart';

/// PreorderCampaign
///
/// Properties:
/// * [cartRule] 
/// * [endDate] 
/// * [id] 
/// * [name] 
/// * [orderStatusCode] 
/// * [releaseNote] 
/// * [showCountdown] 
/// * [slot] 
/// * [startDate] 
/// * [stockBehavior] 
@BuiltValue()
abstract class PreorderCampaign implements Built<PreorderCampaign, PreorderCampaignBuilder> {
  @BuiltValueField(wireName: r'cart_rule')
  JsonObject? get cartRule;

  @BuiltValueField(wireName: r'end_date')
  String get endDate;

  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'order_status_code')
  String? get orderStatusCode;

  @BuiltValueField(wireName: r'release_note')
  String? get releaseNote;

  @BuiltValueField(wireName: r'show_countdown')
  bool? get showCountdown;

  @BuiltValueField(wireName: r'slot')
  PreorderSlot? get slot;

  @BuiltValueField(wireName: r'start_date')
  String get startDate;

  @BuiltValueField(wireName: r'stock_behavior')
  PreorderStockBehavior? get stockBehavior;
  // enum stockBehaviorEnum {  IN_STOCK_ONLY,  OUT_OF_STOCK_ONLY,  };

  PreorderCampaign._();

  factory PreorderCampaign([void updates(PreorderCampaignBuilder b)]) = _$PreorderCampaign;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PreorderCampaignBuilder b) => b
      ..showCountdown = false;

  @BuiltValueSerializer(custom: true)
  static Serializer<PreorderCampaign> get serializer => _$PreorderCampaignSerializer();
}

class _$PreorderCampaignSerializer implements PrimitiveSerializer<PreorderCampaign> {
  @override
  final Iterable<Type> types = const [PreorderCampaign, _$PreorderCampaign];

  @override
  final String wireName = r'PreorderCampaign';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PreorderCampaign object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.cartRule != null) {
      yield r'cart_rule';
      yield serializers.serialize(
        object.cartRule,
        specifiedType: const FullType.nullable(JsonObject),
      );
    }
    yield r'end_date';
    yield serializers.serialize(
      object.endDate,
      specifiedType: const FullType(String),
    );
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    if (object.orderStatusCode != null) {
      yield r'order_status_code';
      yield serializers.serialize(
        object.orderStatusCode,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.releaseNote != null) {
      yield r'release_note';
      yield serializers.serialize(
        object.releaseNote,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.showCountdown != null) {
      yield r'show_countdown';
      yield serializers.serialize(
        object.showCountdown,
        specifiedType: const FullType(bool),
      );
    }
    if (object.slot != null) {
      yield r'slot';
      yield serializers.serialize(
        object.slot,
        specifiedType: const FullType(PreorderSlot),
      );
    }
    yield r'start_date';
    yield serializers.serialize(
      object.startDate,
      specifiedType: const FullType(String),
    );
    if (object.stockBehavior != null) {
      yield r'stock_behavior';
      yield serializers.serialize(
        object.stockBehavior,
        specifiedType: const FullType(PreorderStockBehavior),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    PreorderCampaign object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PreorderCampaignBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'cart_rule':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(JsonObject),
          ) as JsonObject?;
          if (valueDes == null) continue;
          result.cartRule = valueDes;
          break;
        case r'end_date':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.endDate = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'order_status_code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.orderStatusCode = valueDes;
          break;
        case r'release_note':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.releaseNote = valueDes;
          break;
        case r'show_countdown':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.showCountdown = valueDes;
          break;
        case r'slot':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(PreorderSlot),
          ) as PreorderSlot;
          result.slot.replace(valueDes);
          break;
        case r'start_date':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.startDate = valueDes;
          break;
        case r'stock_behavior':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(PreorderStockBehavior),
          ) as PreorderStockBehavior;
          result.stockBehavior = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PreorderCampaign deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PreorderCampaignBuilder();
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

