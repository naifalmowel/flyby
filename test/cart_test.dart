import 'package:flutter_test/flutter_test.dart';
import 'package:flyby/packages/shared_models/cart_item_model.dart';
import 'package:flyby/packages/shared_models/product_model.dart';

void main() {
  group('CartItemModel Calculations', () {
    test('Calculates unit price correctly with size and add-ons', () {
      const product = ProductModel(
        id: 'p1',
        categoryId: 'cat1',
        nameAr: 'سبانيش لاتيه',
        nameEn: 'Spanish Latte',
        descAr: 'وصف',
        descEn: 'desc',
        imageUrl: '',
        basePrice: 20.0,
      );

      const size = ProductSizeModel(
        id: 'lrg',
        nameAr: 'كبير',
        nameEn: 'Large',
        priceModifier: 4.0,
      );

      const addOn = ProductAddOnModel(
        id: 'ao1',
        nameAr: 'إسبريسو',
        nameEn: 'Espresso',
        price: 5.0,
      );

      final cartItem = CartItemModel(
        id: 'item1',
        product: product,
        selectedSize: size,
        selectedAddOns: [addOn],
        quantity: 2,
      );

      // Unit price = 20 (base) + 4 (size) + 5 (add-on) = 29
      expect(cartItem.unitPrice, equals(29.0));
      // Total price = 29 * 2 = 58
      expect(cartItem.totalPrice, equals(58.0));
    });
  });
}
