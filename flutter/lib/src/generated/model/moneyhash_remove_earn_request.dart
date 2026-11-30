//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'moneyhash_remove_earn_request.g.dart';

/// MoneyhashRemoveEarnRequest
///
/// Properties:
/// * [loyaltyProgram] 
/// * [mobileWalletNumber] 
/// * [remove] 
/// * [usageId] 
@BuiltValue()
abstract class MoneyhashRemoveEarnRequest implements Built<MoneyhashRemoveEarnRequest, MoneyhashRemoveEarnRequestBuilder> {
  @BuiltValueField(wireName: r'loyalty_program')
  String get loyaltyProgram;

  @BuiltValueField(wireName: r'mobile_wallet_number')
  String get mobileWalletNumber;

  @BuiltValueField(wireName: r'remove')
  bool get remove;

  @BuiltValueField(wireName: r'usage_id')
  String get usageId;

  MoneyhashRemoveEarnRequest._();

  factory MoneyhashRemoveEarnRequest([void updates(MoneyhashRemoveEarnRequestBuilder b)]) = _$MoneyhashRemoveEarnRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(MoneyhashRemoveEarnRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<MoneyhashRemoveEarnRequest> get serializer => _$MoneyhashRemoveEarnRequestSerializer();
}

class _$MoneyhashRemoveEarnRequestSerializer implements PrimitiveSerializer<MoneyhashRemoveEarnRequest> {
  @override
  final Iterable<Type> types = const [MoneyhashRemoveEarnRequest, _$MoneyhashRemoveEarnRequest];

  @override
  final String wireName = r'MoneyhashRemoveEarnRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    MoneyhashRemoveEarnRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'loyalty_program';
    yield serializers.serialize(
      object.loyaltyProgram,
      specifiedType: const FullType(String),
    );
    yield r'mobile_wallet_number';
    yield serializers.serialize(
      object.mobileWalletNumber,
      specifiedType: const FullType(String),
    );
    yield r'remove';
    yield serializers.serialize(
      object.remove,
      specifiedType: const FullType(bool),
    );
    yield r'usage_id';
    yield serializers.serialize(
      object.usageId,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    MoneyhashRemoveEarnRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required MoneyhashRemoveEarnRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'loyalty_program':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.loyaltyProgram = valueDes;
          break;
        case r'mobile_wallet_number':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.mobileWalletNumber = valueDes;
          break;
        case r'remove':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.remove = valueDes;
          break;
        case r'usage_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.usageId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  MoneyhashRemoveEarnRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = MoneyhashRemoveEarnRequestBuilder();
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

