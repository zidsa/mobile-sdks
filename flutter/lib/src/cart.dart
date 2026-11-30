import 'package:built_collection/built_collection.dart';

import 'generated/generated.dart';

/// The native cart: every call goes to the storefront API on the session's cookies.
///
/// The shopper can browse and edit the cart here without the checkout WebView; the WebView only
/// sees the cart once it opens, on the same session.
class ZidCart {
  ZidCart(this.client);

  final ZidMobileSdks client;

  CheckoutApi get _api => client.getCheckoutApi();

  Future<Cart> cart() async {
    final response = await _api.getCart();
    return response.data ?? (throw StateError('GET /cart returned no cart'));
  }

  Future<int> count() async => (await cart()).productsCount ?? 0;

  Future<CartItemResponse> add(
    String productId, {
    int quantity = 1,
    List<CustomOption>? options,
  }) async {
    final body = BodyAddCartItemCartItemsPost((b) {
      b
        ..productId = productId
        ..quantity = quantity;
      if (options != null) b.customFields = ListBuilder<CustomOption>(options);
    });
    final response = await _api.addCartItem(bodyAddCartItemCartItemsPost: body);
    return response.data ??
        (throw StateError('POST /cart/items returned no item'));
  }

  Future<CartItemResponse> setQuantity(String itemId, int quantity) async {
    final response = await _api.updateCartItem(
      itemId: itemId,
      quantity: quantity,
    );
    return response.data ??
        (throw StateError('PATCH /cart/items/$itemId returned no item'));
  }

  Future<CartItemResponse> remove(String itemId) async {
    final response = await _api.removeCartItem(itemId: itemId);
    return response.data ??
        (throw StateError('DELETE /cart/items/$itemId returned no item'));
  }
}
