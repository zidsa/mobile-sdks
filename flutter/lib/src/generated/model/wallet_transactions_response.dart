//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:zid_mobile_sdks/src/generated/model/wallet_transaction.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'wallet_transactions_response.g.dart';

/// WalletTransactionsResponse
///
/// Properties:
/// * [page] 
/// * [pageSize] 
/// * [results] 
/// * [total] 
@BuiltValue()
abstract class WalletTransactionsResponse implements Built<WalletTransactionsResponse, WalletTransactionsResponseBuilder> {
  @BuiltValueField(wireName: r'page')
  int get page;

  @BuiltValueField(wireName: r'page_size')
  int get pageSize;

  @BuiltValueField(wireName: r'results')
  BuiltList<WalletTransaction> get results;

  @BuiltValueField(wireName: r'total')
  int get total;

  WalletTransactionsResponse._();

  factory WalletTransactionsResponse([void updates(WalletTransactionsResponseBuilder b)]) = _$WalletTransactionsResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(WalletTransactionsResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<WalletTransactionsResponse> get serializer => _$WalletTransactionsResponseSerializer();
}

class _$WalletTransactionsResponseSerializer implements PrimitiveSerializer<WalletTransactionsResponse> {
  @override
  final Iterable<Type> types = const [WalletTransactionsResponse, _$WalletTransactionsResponse];

  @override
  final String wireName = r'WalletTransactionsResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    WalletTransactionsResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'page';
    yield serializers.serialize(
      object.page,
      specifiedType: const FullType(int),
    );
    yield r'page_size';
    yield serializers.serialize(
      object.pageSize,
      specifiedType: const FullType(int),
    );
    yield r'results';
    yield serializers.serialize(
      object.results,
      specifiedType: const FullType(BuiltList, [FullType(WalletTransaction)]),
    );
    yield r'total';
    yield serializers.serialize(
      object.total,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    WalletTransactionsResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required WalletTransactionsResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'page':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.page = valueDes;
          break;
        case r'page_size':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.pageSize = valueDes;
          break;
        case r'results':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(WalletTransaction)]),
          ) as BuiltList<WalletTransaction>;
          result.results.replace(valueDes);
          break;
        case r'total':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.total = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  WalletTransactionsResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = WalletTransactionsResponseBuilder();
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

