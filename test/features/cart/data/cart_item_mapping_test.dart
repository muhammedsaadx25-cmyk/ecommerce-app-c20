import 'package:ecommerce_app/features/cart/data/model/CartItem.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CartItem model mapping', () {
    test('maps product._id / product.id separately from cart item _id', () {
      final json = {
        'count': 2,
        '_id': 'cart-item-subdoc-id',
        'price': 300,
        'product': {
          '_id': 'actual-product-id',
          'title': 'Sample Product',
          'quantity': 15,
          'imageCover': 'https://example.com/img.png',
        },
      };

      final entity = CartItem.fromJson(json).toCartItemEntity();

      expect(entity.id, 'cart-item-subdoc-id');
      expect(entity.cartItemProductEntity?.id, 'actual-product-id');
      expect(entity.cartItemProductEntity?.title, 'Sample Product');
    });

    test('prefers product.id when both id and _id are present', () {
      final json = {
        'count': 1,
        '_id': 'cart-item-subdoc-id',
        'price': 100,
        'product': {
          '_id': 'mongo-id',
          'id': 'product-id-field',
          'title': 'Sample Product',
          'quantity': 5,
          'imageCover': 'https://example.com/img.png',
        },
      };

      final entity = CartItem.fromJson(json).toCartItemEntity();

      expect(entity.cartItemProductEntity?.id, 'product-id-field');
    });
  });
}
