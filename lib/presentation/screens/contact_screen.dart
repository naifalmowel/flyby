import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../packages/core/flyby_colors.dart';
import '../../packages/localization/localization_provider.dart';

class ContactScreen extends ConsumerStatefulWidget {
  const ContactScreen({super.key});

  @override
  ConsumerState<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends ConsumerState<ContactScreen> {
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _msgController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _msgController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = ref.watch(stringsProvider);
    final isArabic = strings.isArabic;
    final isDesktop = MediaQuery.of(context).size.width > 900;

    return Scaffold(
      backgroundColor: FlybyColors.background,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // 1. Full-Page Cover Background with Animated Logo / Cover Asset Overlay
          Positioned.fill(
            child: Image.asset(
              'assets/images/cover.webp',
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => Container(color: FlybyColors.burgundyDark),
            ),
          ),

          // Translucent Dark Glass Overlay Mask for High Legibility & Premium Atmosphere
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    FlybyColors.background.withValues(alpha: 0.94),
                    FlybyColors.background.withValues(alpha: 0.88),
                    FlybyColors.burgundyDark.withValues(alpha: 0.92),
                  ],
                  stops: const [0.0, 0.5, 1.0],
                ),
              ),
            ),
          ),

          // 2. Main Page Scrollable Content Canvas
          SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: isDesktop ? 64 : 16,
                vertical: isDesktop ? 40 : 20,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1200),
                  child: Column(
                    children: [
                      // Header Section with Logo & Title
                      Padding(
                        padding: const EdgeInsets.only(top: 24, bottom: 28),
                        child: Column(
                          children: [

                            ShadBadge(
                              backgroundColor: FlybyColors.burgundy,
                              foregroundColor: FlybyColors.grayishBlue,
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(LucideIcons.sparkles, size: 12, color: FlybyColors.grayishBlue),
                                  const SizedBox(width: 6),
                                  Text(
                                    isArabic ? 'خدمة العملاء على مدار الساعة' : 'Customer Concierge 24/7',
                                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              strings.contactUs,
                              style: TextStyle(
                                fontWeight: FontWeight.w900,
                                fontSize: isDesktop ? 34 : 24,
                                color: FlybyColors.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              isArabic
                                  ? 'نحن هنا لخدمتك دائماً ولتقديم أجود أنواع القهوة والمأكولات في الإمارات'
                                  : 'We are always here to serve you and deliver the ultimate specialty coffee experience in the UAE',
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 14,
                                color: FlybyColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Desktop Web 2-Column Split Layout / Mobile Stack Layout
                      Flex(
                        direction: isDesktop ? Axis.horizontal : Axis.vertical,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Left Column: Interactive Contact Form (Glassmorphic ShadCard)
                          Expanded(
                            flex: isDesktop ? 3 : 0,
                            child: ShadCard(
                              backgroundColor: FlybyColors.surfaceCard.withValues(alpha: 0.95),
                              padding: EdgeInsets.all(isDesktop ? 28 : 20),
                              border: ShadBorder.all(
                                color: FlybyColors.border,
                                width: 1.0,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(10),
                                        decoration: BoxDecoration(
                                          color: FlybyColors.burgundy.withValues(alpha: 0.1),
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Icon(LucideIcons.messageSquare, color: FlybyColors.burgundy, size: 20),
                                      ),
                                      const SizedBox(width: 12),
                                      Text(
                                        isArabic ? 'أرسل لنا استفسارك مباشرة:' : 'Send Us a Direct Message:',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 18,
                                          color: FlybyColors.textPrimary,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 20),
                                  ShadInput(
                                    controller: _nameController,
                                    placeholder: Text(isArabic ? 'الاسم الكامل' : 'Full Name'),
                                    leading: const Icon(LucideIcons.user, size: 18, color: FlybyColors.textMuted),
                                  ),
                                  const SizedBox(height: 14),
                                  ShadInput(
                                    controller: _phoneController,
                                    keyboardType: TextInputType.phone,
                                    placeholder: Text(isArabic ? 'رقم الهاتف / الواتساب' : 'Phone / WhatsApp Number'),
                                    leading: const Icon(LucideIcons.phone, size: 18, color: FlybyColors.textMuted),
                                  ),
                                  const SizedBox(height: 14),
                                  ShadInput(
                                    controller: _emailController,
                                    keyboardType: TextInputType.emailAddress,
                                    placeholder: Text(isArabic ? 'البريد الإلكتروني' : 'Email Address'),
                                    leading: const Icon(LucideIcons.mail, size: 18, color: FlybyColors.textMuted),
                                  ),
                                  const SizedBox(height: 14),
                                  ShadInput(
                                    controller: _msgController,
                                    maxLines: 4,
                                    placeholder: Text(isArabic ? 'اكتب رسالتك أو استفسارك هنا...' : 'Type your message or inquiry here...'),
                                  ),
                                  const SizedBox(height: 22),
                                  ShadButton(
                                    size: ShadButtonSize.lg,
                                    backgroundColor: FlybyColors.burgundy,
                                    foregroundColor: Colors.white,
                                    onPressed: () {
                                      if (_nameController.text.isEmpty || _msgController.text.isEmpty) {
                                        showFlybyToast(context, isArabic ? 'يرجى إدخال جميع الحقول الأساسية' : 'Please complete all required fields');
                                        return;
                                      }
                                      final url = Uri.parse('mailto:info@flyby.ae?subject=Contact%20Form&body=${Uri.encodeComponent(_msgController.text)}');
                                      launchUrl(url);
                                      showFlybyToast(context, isArabic ? 'تم استلام رسالتك، سنرد عليك قريباً' : 'Message received! We will reply shortly.');
                                      _nameController.clear();
                                      _phoneController.clear();
                                      _emailController.clear();
                                      _msgController.clear();
                                    },
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        const Icon(LucideIcons.send, size: 16, color: Colors.white),
                                        const SizedBox(width: 8),
                                        Text(
                                          isArabic ? 'إرسال الرسالة الآن' : 'Submit Message Now',
                                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          if (isDesktop) const SizedBox(width: 24) else const SizedBox(height: 20),

                          // Right Column: Direct Channels Grid
                          Expanded(
                            flex: isDesktop ? 2 : 0,
                            child: Column(
                              children: [
                                // WhatsApp Channel Card
                                ShadCard(
                                  backgroundColor: FlybyColors.surfaceCard.withValues(alpha: 0.95),
                                  padding: const EdgeInsets.all(18),
                                  child: InkWell(
                                    onTap: () => launchUrl(Uri.parse('https://wa.me/971501234567')),
                                    borderRadius: BorderRadius.circular(12),
                                    child: Row(
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.all(12),
                                          decoration: BoxDecoration(
                                            color: FlybyColors.whatsappGreen.withValues(alpha: 0.12),
                                            shape: BoxShape.circle,
                                          ),
                                          child: const Icon(LucideIcons.messageSquare, color: FlybyColors.whatsappGreen, size: 24),
                                        ),
                                        const SizedBox(width: 14),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                isArabic ? 'محادثة الواتساب الفورية' : 'Instant WhatsApp Support',
                                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: FlybyColors.textPrimary),
                                              ),
                                              const SizedBox(height: 2),
                                              const Text('+971 50 123 4567', style: TextStyle(fontSize: 13, color: FlybyColors.textSecondary)),
                                            ],
                                          ),
                                        ),
                                        const Icon(LucideIcons.externalLink, size: 16, color: FlybyColors.textMuted),
                                      ],
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 12),

                                // Email Card
                                ShadCard(
                                  backgroundColor: FlybyColors.surfaceCard.withValues(alpha: 0.95),
                                  padding: const EdgeInsets.all(18),
                                  child: InkWell(
                                    onTap: () => launchUrl(Uri.parse('mailto:info@flyby.ae')),
                                    borderRadius: BorderRadius.circular(12),
                                    child: Row(
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.all(12),
                                          decoration: BoxDecoration(
                                            color: FlybyColors.burgundy.withValues(alpha: 0.1),
                                            shape: BoxShape.circle,
                                          ),
                                          child: const Icon(LucideIcons.mail, color: FlybyColors.burgundy, size: 24),
                                        ),
                                        const SizedBox(width: 14),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                isArabic ? 'البريد الإلكتروني الرسمي' : 'Official Email Inquiries',
                                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: FlybyColors.textPrimary),
                                              ),
                                              const SizedBox(height: 2),
                                              const Text('info@flyby.ae', style: TextStyle(fontSize: 13, color: FlybyColors.textSecondary)),
                                            ],
                                          ),
                                        ),
                                        const Icon(LucideIcons.externalLink, size: 16, color: FlybyColors.textMuted),
                                      ],
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 12),

                                // Service Hours Card
                                ShadCard(
                                  backgroundColor: FlybyColors.surfaceCard.withValues(alpha: 0.95),
                                  padding: const EdgeInsets.all(18),
                                  child: Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(12),
                                        decoration: BoxDecoration(
                                          color: FlybyColors.grayishBlue.withValues(alpha: 0.15),
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Icon(LucideIcons.clock, color: FlybyColors.burgundy, size: 24),
                                      ),
                                      const SizedBox(width: 14),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              isArabic ? 'ساعات استقبال الطلبات' : 'Service & Operating Hours',
                                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: FlybyColors.textPrimary),
                                            ),
                                            const SizedBox(height: 2),
                                            Text(
                                              isArabic ? 'يومياً من 7:00 صباحاً حتى 12:00 منتصف الليل' : 'Daily 7:00 AM – 12:00 AM',
                                              style: const TextStyle(fontSize: 12, color: FlybyColors.textSecondary),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 12),

                                // Main HQ Location Card
                                ShadCard(
                                  backgroundColor: FlybyColors.surfaceCard.withValues(alpha: 0.95),
                                  padding: const EdgeInsets.all(18),
                                  child: Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(12),
                                        decoration: BoxDecoration(
                                          color: FlybyColors.grayishBlue.withValues(alpha: 0.2),
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Icon(LucideIcons.mapPin, color: FlybyColors.burgundy, size: 24),
                                      ),
                                      const SizedBox(width: 14),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              isArabic ? 'المقر الرئيسي' : 'UAE Headquarters',
                                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: FlybyColors.textPrimary),
                                            ),
                                            const SizedBox(height: 2),
                                            Text(
                                              isArabic ? 'دولة الإمارات العربية المتحدة — دبي / أبوظبي' : 'United Arab Emirates — Dubai & Abu Dhabi',
                                              style: const TextStyle(fontSize: 12, color: FlybyColors.textSecondary),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 60),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
