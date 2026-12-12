import 'package:flutter_test/flutter_test.dart';
import 'package:flyby/packages/shared_models/branch_model.dart';
import 'package:flyby/packages/shared_models/cart_item_model.dart';
import 'package:flyby/packages/shared_models/product_model.dart';
import 'package:flyby/packages/whatsapp_orders/whatsapp_order_service.dart';

void main() {
  group('WhatsAppOrderService Format Tests', () {
    test('Formats Arabic order message with branch and item details', () {
      const branch = BranchModel(
        id: 'b1',
        nameAr: 'فرع دبي مارينا',
        nameEn: 'Dubai Marina',
        addressAr: 'العنوان',
        addressEn: 'Address',
        lat: 25.0,
        lng: 55.0,
        whatsappNumber: '971501234567',
        workingHoursAr: '',
        workingHoursEn: '',
        imageUrl: '',
      );

      const product = ProductModel(
        id: 'p1',
        categoryId: 'cat1',
        nameAr: 'سبانيش لاتيه',
        nameEn: 'Spanish Latte',
        descAr: '',
        descEn: '',
        imageUrl: '',
        basePrice: 22.0,
      );

      final item = CartItemModel(
        id: 'i1',
        product: product,
        quantity: 1,
      );

      final msg = WhatsAppOrderService.formatOrderMessage(
        cartItems: [item],
        branch: branch,
        totalAmount: 22.0,
        isArabic: true,
      );

      expect(msg, contains('طلب جديد من التطبيق - FLYBY'));
      expect(msg, contains('فرع دبي مارينا'));
      expect(msg, contains('سبانيش لاتيه'));
      expect(msg, contains('22.00 د.إ'));
    });
  });
}
