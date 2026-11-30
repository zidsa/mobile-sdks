//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:dio/dio.dart';

import 'package:zid_mobile_sdks/src/generated/api_util.dart';
import 'package:zid_mobile_sdks/src/generated/model/brand.dart';
import 'package:zid_mobile_sdks/src/generated/model/http_validation_error.dart';
import 'package:zid_mobile_sdks/src/generated/model/paginated_brands.dart';

class BrandsApi {

  final Dio _dio;

  final Serializers _serializers;

  const BrandsApi(this._dio, this._serializers);

  /// Brand Details Api
  /// 
  ///
  /// Parameters:
  /// * [slug] 
  /// * [page] - Page number
  /// * [pageSize] - Items per page
  /// * [q] 
  /// * [sortBy] 
  /// * [order] 
  /// * [categories] - Filter by category
  /// * [brand] - Filter by brand id
  /// * [priceMin] - Minimum price filter
  /// * [priceMax] - Maximum price filter
  /// * [onSale] - Filter on sale products
  /// * [attributeValues] - Filter by attribute values
  /// * [availability] - Stock availability filter: in_stock, out_of_stock
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [Brand] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<Brand>> brandDetails({ 
    required String slug,
    String? page,
    String? pageSize,
    String? q,
    String? sortBy,
    String? order,
    String? categories,
    String? brand,
    String? priceMin,
    String? priceMax,
    String? onSale,
    String? attributeValues,
    String? availability,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/brands/{slug}'.replaceAll('{' r'slug' '}', encodeQueryParameter(_serializers, slug, const FullType(String)).toString());
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _queryParameters = <String, dynamic>{
      if (page != null) r'page': encodeQueryParameter(_serializers, page, const FullType(String)),
      if (pageSize != null) r'page_size': encodeQueryParameter(_serializers, pageSize, const FullType(String)),
      if (q != null) r'q': encodeQueryParameter(_serializers, q, const FullType(String)),
      if (sortBy != null) r'sort_by': encodeQueryParameter(_serializers, sortBy, const FullType(String)),
      if (order != null) r'order': encodeQueryParameter(_serializers, order, const FullType(String)),
      if (categories != null) r'categories': encodeQueryParameter(_serializers, categories, const FullType(String)),
      if (brand != null) r'brand': encodeQueryParameter(_serializers, brand, const FullType(String)),
      if (priceMin != null) r'price_min': encodeQueryParameter(_serializers, priceMin, const FullType(String)),
      if (priceMax != null) r'price_max': encodeQueryParameter(_serializers, priceMax, const FullType(String)),
      if (onSale != null) r'on_sale': encodeQueryParameter(_serializers, onSale, const FullType(String)),
      if (attributeValues != null) r'attribute_values': encodeQueryParameter(_serializers, attributeValues, const FullType(String)),
      if (availability != null) r'availability': encodeQueryParameter(_serializers, availability, const FullType(String)),
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    Brand? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(Brand),
      ) as Brand;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<Brand>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// List Brands Api
  /// 
  ///
  /// Parameters:
  /// * [page] - Page number
  /// * [pageSize] - Items per page
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [PaginatedBrands] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<PaginatedBrands>> listBrands({ 
    String? page,
    String? pageSize,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/brands';
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _queryParameters = <String, dynamic>{
      if (page != null) r'page': encodeQueryParameter(_serializers, page, const FullType(String)),
      if (pageSize != null) r'page_size': encodeQueryParameter(_serializers, pageSize, const FullType(String)),
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    PaginatedBrands? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(PaginatedBrands),
      ) as PaginatedBrands;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<PaginatedBrands>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

}
