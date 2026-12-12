import 'package:url_launcher/url_launcher.dart';
import '../shared_models/branch_model.dart';
import '../shared_models/cart_item_model.dart';

class WhatsAppOrderResult {
  final bool success;
  final String? errorMessage;

  const WhatsAppOrderResult({required this.success, this.errorMessage});
}

class WhatsAppOrderService {
  /// Formats bilingual itemized order text
  static String formatOrderMessage({
    required List<CartItemModel> cartItems,
    required BranchModel branch,
    required double totalAmount,
    required bool isArabic,
  }) {
    final buffer = StringBuffer();

    if (isArabic) {
      buffer.writeln('☕ *طلب جديد من التطبيق - FLYBY* ☕');
      buffer.writeln('_"محطة تستحق الحب"_');
      buffer.writeln('--------------------------------');
      buffer.writeln('📍 *الفرع المحدد:* ${branch.nameAr}');
      buffer.writeln('🏠 *العنوان:* ${branch.addressAr}');
      buffer.writeln('--------------------------------');
      buffer.writeln('📋 *تفاصيل الطلب:*');
      buffer.writeln('');

      for (int i = 0; i < cartItems.length; i++) {
        final item = cartItems[i];
        buffer.writeln('• *${item.quantity}x ${item.product.nameAr}*');
        if (item.selectedSize != null) {
          buffer.writeln('   - الحجم: ${item.selectedSize!.nameAr}');
        }
        if (item.selectedAddOns.isNotEmpty) {
          final addOnsText = item.selectedAddOns.map((a) => a.nameAr).join('، ');
          buffer.writeln('   - الإضافات: $addOnsText');
        }
        buffer.writeln('   - السعر: ${item.totalPrice.toStringAsFixed(2)} د.إ');
        buffer.writeln('');
      }

      buffer.writeln('--------------------------------');
      buffer.writeln('💰 *المجموع الكلي:* ${totalAmount.toStringAsFixed(2)} د.إ');
      buffer.writeln('--------------------------------');
      buffer.writeln('شكراً لاختياركم فلاي باي! ❤️');
    } else {
      buffer.writeln('☕ *New App Order - FLYBY* ☕');
      buffer.writeln('_"A Stop Worth Loving"_');
      buffer.writeln('--------------------------------');
      buffer.writeln('📍 *Selected Branch:* ${branch.nameEn}');
      buffer.writeln('🏠 *Address:* ${branch.addressEn}');
      buffer.writeln('--------------------------------');
      buffer.writeln('📋 *Order Details:*');
      buffer.writeln('');

      for (int i = 0; i < cartItems.length; i++) {
        final item = cartItems[i];
        buffer.writeln('• *${item.quantity}x ${item.product.nameEn}*');
        if (item.selectedSize != null) {
          buffer.writeln('   - Size: ${item.selectedSize!.nameEn}');
        }
        if (item.selectedAddOns.isNotEmpty) {
          final addOnsText = item.selectedAddOns.map((a) => a.nameEn).join(', ');
          buffer.writeln('   - Add-ons: $addOnsText');
        }
        buffer.writeln('   - Price: ${item.totalPrice.toStringAsFixed(2)} AED');
        buffer.writeln('');
      }

      buffer.writeln('--------------------------------');
      buffer.writeln('💰 *Total Amount:* ${totalAmount.toStringAsFixed(2)} AED');
      buffer.writeln('--------------------------------');
      buffer.writeln('Thank you for choosing FLYBY! ❤️');
    }

    return buffer.toString();
  }

  /// Sends the formatted message to the selected branch's WhatsApp number
  static Future<WhatsAppOrderResult> sendOrder({
    required List<CartItemModel> cartItems,
    required BranchModel branch,
    required double totalAmount,
    required bool isArabic,
  }) async {
    final cleanPhone = branch.whatsappNumber.replaceAll(RegExp(r'[^0-9]'), '');
    if (cleanPhone.isEmpty) {
      return WhatsAppOrderResult(
        success: false,
        errorMessage: isArabic
            ? 'رقم الواتساب غير مهيأ لهذا الفرع حالياً'
            : 'WhatsApp number is not configured for this branch',
      );
    }

    final message = formatOrderMessage(
      cartItems: cartItems,
      branch: branch,
      totalAmount: totalAmount,
      isArabic: isArabic,
    );

    final encodedMessage = Uri.encodeComponent(message);
    final waUrl = Uri.parse('https://wa.me/$cleanPhone?text=$encodedMessage');

    try {
      if (await canLaunchUrl(waUrl)) {
        final launched = await launchUrl(waUrl, mode: LaunchMode.externalApplication);
        if (launched) {
          return const WhatsAppOrderResult(success: true);
        }
      }

      // Fallback url launch
      final fallbackUrl = Uri.parse('https://api.whatsapp.com/send?phone=$cleanPhone&text=$encodedMessage');
      if (await canLaunchUrl(fallbackUrl)) {
        await launchUrl(fallbackUrl, mode: LaunchMode.externalApplication);
        return const WhatsAppOrderResult(success: true);
      }

      return WhatsAppOrderResult(
        success: false,
        errorMessage: isArabic
            ? 'تعذر فتح تطبيق الواتساب تلقائياً'
            : 'Could not launch WhatsApp application',
      );
    } catch (e) {
      return WhatsAppOrderResult(
        success: false,
        errorMessage: e.toString(),
      );
    }
  }
}
