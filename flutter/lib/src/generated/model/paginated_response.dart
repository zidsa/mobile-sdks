//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'paginated_response.g.dart';

/// PaginatedResponse
///
/// Properties:
/// * [count] 
/// * [page] - Page number
/// * [pageSize] - Items per page
/// * [pagesCount] 
/// * [results] 
@BuiltValue()
abstract class PaginatedResponse implements Built<PaginatedResponse, PaginatedResponseBuilder> {
  @BuiltValueField(wireName: r'count')
  int get count;

  /// Page number
  @BuiltValueField(wireName: r'page')
  int? get page;

  /// Items per page
  @BuiltValueField(wireName: r'page_size')
  int? get pageSize;

  @BuiltValueField(wireName: r'pages_count')
  int get pagesCount;

  @BuiltValueField(wireName: r'results')
  BuiltList<JsonObject?> get results;

  PaginatedResponse._();

  factory PaginatedResponse([void updates(PaginatedResponseBuilder b)]) = _$PaginatedResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PaginatedResponseBuilder b) => b
      ..page = 1
      ..pageSize = 24;

  @BuiltValueSerializer(custom: true)
  static Serializer<PaginatedResponse> get serializer => _$PaginatedResponseSerializer();
}

class _$PaginatedResponseSerializer implements PrimitiveSerializer<PaginatedResponse> {
  @override
  final Iterable<Type> types = const [PaginatedResponse, _$PaginatedResponse];

  @override
  final String wireName = r'PaginatedResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PaginatedResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'count';
    yield serializers.serialize(
      object.count,
      specifiedType: const FullType(int),
    );
    if (object.page != null) {
      yield r'page';
      yield serializers.serialize(
        object.page,
        specifiedType: const FullType(int),
      );
    }
    if (object.pageSize != null) {
      yield r'page_size';
      yield serializers.serialize(
        object.pageSize,
        specifiedType: const FullType(int),
      );
    }
    yield r'pages_count';
    yield serializers.serialize(
      object.pagesCount,
      specifiedType: const FullType(int),
    );
    yield r'results';
    yield serializers.serialize(
      object.results,
      specifiedType: const FullType(BuiltList, [FullType.nullable(JsonObject)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    PaginatedResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PaginatedResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'count':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.count = valueDes;
          break;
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
        case r'pages_count':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.pagesCount = valueDes;
          break;
        case r'results':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType.nullable(JsonObject)]),
          ) as BuiltList<JsonObject?>;
          result.results.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PaginatedResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PaginatedResponseBuilder();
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

