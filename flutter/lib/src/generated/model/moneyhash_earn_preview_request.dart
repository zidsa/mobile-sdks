//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'moneyhash_earn_preview_request.g.dart';

/// MoneyhashEarnPreviewRequest
///
/// Properties:
/// * [loyaltyProgram] 
/// * [mobileWalletNumber] 
@BuiltValue()
abstract class MoneyhashEarnPreviewRequest implements Built<MoneyhashEarnPreviewRequest, MoneyhashEarnPreviewRequestBuilder> {
  @BuiltValueField(wireName: r'loyalty_program')
  String get loyaltyProgram;

  @BuiltValueField(wireName: r'mobile_wallet_number')
  String get mobileWalletNumber;

  MoneyhashEarnPreviewRequest._();

  factory MoneyhashEarnPreviewRequest([void updates(MoneyhashEarnPreviewRequestBuilder b)]) = _$MoneyhashEarnPreviewRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(MoneyhashEarnPreviewRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<MoneyhashEarnPreviewRequest> get serializer => _$MoneyhashEarnPreviewRequestSerializer();
}

class _$MoneyhashEarnPreviewRequestSerializer implements PrimitiveSerializer<MoneyhashEarnPreviewRequest> {
  @override
  final Iterable<Type> types = const [MoneyhashEarnPreviewRequest, _$MoneyhashEarnPreviewRequest];

  @override
  final String wireName = r'MoneyhashEarnPreviewRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    MoneyhashEarnPreviewRequest object, {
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
  }

  @override
  Object serialize(
    Serializers serializers,
    MoneyhashEarnPreviewRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required MoneyhashEarnPreviewRequestBuilder result,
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
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  MoneyhashEarnPreviewRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = MoneyhashEarnPreviewRequestBuilder();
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

