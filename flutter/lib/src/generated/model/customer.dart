//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'customer.g.dart';

/// Customer
///
/// Properties:
/// * [createdAt] - Format: 'YYYY-MM-DD HH:MM:SS'
/// * [email] 
/// * [hashedEmail] 
/// * [hashedId] - SHA-256 hash of the customer's ID
/// * [hashedMobile] - SHA-256 hash of the customer's mobile number
/// * [id] - Customer's unique identifier
/// * [isNewsletterSubscriber] - Flag that indicates if the customer subscribes to the newsletter
/// * [mobile] 
/// * [mobileObject] 
/// * [name] - Customer's first name
/// * [updatedAt] - Format: 'YYYY-MM-DD HH:MM:SS'
/// * [verified] - Indicates whether the customer's account is verified
@BuiltValue()
abstract class Customer implements Built<Customer, CustomerBuilder> {
  /// Format: 'YYYY-MM-DD HH:MM:SS'
  @BuiltValueField(wireName: r'created_at')
  String get createdAt;

  @BuiltValueField(wireName: r'email')
  String? get email;

  @BuiltValueField(wireName: r'hashed_email')
  String? get hashedEmail;

  /// SHA-256 hash of the customer's ID
  @BuiltValueField(wireName: r'hashed_id')
  String get hashedId;

  /// SHA-256 hash of the customer's mobile number
  @BuiltValueField(wireName: r'hashed_mobile')
  String get hashedMobile;

  /// Customer's unique identifier
  @BuiltValueField(wireName: r'id')
  int get id;

  /// Flag that indicates if the customer subscribes to the newsletter
  @BuiltValueField(wireName: r'is_newsletter_subscriber')
  bool get isNewsletterSubscriber;

  @BuiltValueField(wireName: r'mobile')
  String? get mobile;

  @BuiltValueField(wireName: r'mobile_object')
  BuiltMap<String, String>? get mobileObject;

  /// Customer's first name
  @BuiltValueField(wireName: r'name')
  String get name;

  /// Format: 'YYYY-MM-DD HH:MM:SS'
  @BuiltValueField(wireName: r'updated_at')
  String get updatedAt;

  /// Indicates whether the customer's account is verified
  @BuiltValueField(wireName: r'verified')
  bool get verified;

  Customer._();

  factory Customer([void updates(CustomerBuilder b)]) = _$Customer;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CustomerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<Customer> get serializer => _$CustomerSerializer();
}

class _$CustomerSerializer implements PrimitiveSerializer<Customer> {
  @override
  final Iterable<Type> types = const [Customer, _$Customer];

  @override
  final String wireName = r'Customer';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    Customer object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'created_at';
    yield serializers.serialize(
      object.createdAt,
      specifiedType: const FullType(String),
    );
    if (object.email != null) {
      yield r'email';
      yield serializers.serialize(
        object.email,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.hashedEmail != null) {
      yield r'hashed_email';
      yield serializers.serialize(
        object.hashedEmail,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'hashed_id';
    yield serializers.serialize(
      object.hashedId,
      specifiedType: const FullType(String),
    );
    yield r'hashed_mobile';
    yield serializers.serialize(
      object.hashedMobile,
      specifiedType: const FullType(String),
    );
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(int),
    );
    yield r'is_newsletter_subscriber';
    yield serializers.serialize(
      object.isNewsletterSubscriber,
      specifiedType: const FullType(bool),
    );
    if (object.mobile != null) {
      yield r'mobile';
      yield serializers.serialize(
        object.mobile,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.mobileObject != null) {
      yield r'mobile_object';
      yield serializers.serialize(
        object.mobileObject,
        specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType(String)]),
      );
    }
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    yield r'updated_at';
    yield serializers.serialize(
      object.updatedAt,
      specifiedType: const FullType(String),
    );
    yield r'verified';
    yield serializers.serialize(
      object.verified,
      specifiedType: const FullType(bool),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    Customer object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CustomerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'created_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.createdAt = valueDes;
          break;
        case r'email':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.email = valueDes;
          break;
        case r'hashed_email':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.hashedEmail = valueDes;
          break;
        case r'hashed_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.hashedId = valueDes;
          break;
        case r'hashed_mobile':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.hashedMobile = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.id = valueDes;
          break;
        case r'is_newsletter_subscriber':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isNewsletterSubscriber = valueDes;
          break;
        case r'mobile':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.mobile = valueDes;
          break;
        case r'mobile_object':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType(String)]),
          ) as BuiltMap<String, String>?;
          if (valueDes == null) continue;
          result.mobileObject.replace(valueDes);
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'updated_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.updatedAt = valueDes;
          break;
        case r'verified':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.verified = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  Customer deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CustomerBuilder();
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

