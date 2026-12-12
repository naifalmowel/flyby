import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../packages/core/flyby_colors.dart';
import '../../packages/localization/localization_provider.dart';

class AboutScreen extends ConsumerWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = ref.watch(stringsProvider);
    final isArabic = strings.isArabic;
    final isDesktop = MediaQuery.of(context).size.width > 900;

    return Scaffold(
      backgroundColor: FlybyColors.background,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header Image Banner
            Container(
              height: isDesktop ? 280 : 220,
              width: double.infinity,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/cover.webp'),
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                color: Colors.black.withValues(alpha: 0.65),
                padding: EdgeInsets.only(
                  top: isDesktop ? 90 : 80,
                  bottom: 24,
                  left: 24,
                  right: 24,
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        strings.aboutTitle,
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: isDesktop ? 32 : 24,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        strings.brandSlogan,
                        style: const TextStyle(
                          color: FlybyColors.grayishBlue,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(isDesktop ? 36 : 20),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 850),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      strings.aboutContent,
                      style: const TextStyle(
                        fontSize: 16,
                        height: 1.7,
                        color: FlybyColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 32),
                    Text(
                      isArabic ? 'قيم ومبادئ علامة فلاي باي:' : 'FLYBY Core Values:',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                        color: FlybyColors.burgundy,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _ValueItem(
                      title: isArabic ? 'الفخامة والجودة العالية (Premium Quality)' : 'Premium Quality',
                      desc: isArabic
                          ? 'نختار أجود حبوب الإسبريسو والمكونات الطازجة لتقديم تجربة تذوق استثنائية.'
                          : 'Selecting single-origin beans and fresh ingredients for a superior taste.',
                      icon: Icons.star_border,
                    ),
                    _ValueItem(
                      title: isArabic ? 'الضيافة والترحيب الدافئ (Welcoming Hospitality)' : 'Warm Hospitality',
                      desc: isArabic
                          ? 'نضمن لك محطة مريحة وممتعة تمنحك الاسترخاء والنشاط أثناء تنقلاتك.'
                          : 'Creating a welcoming sanctuary for relaxation and rejuvenation.',
                      icon: Icons.favorite_border,
                    ),
                    _ValueItem(
                      title: isArabic ? 'الحداثة والابتكار (Modern Elegance)' : 'Modern Elegance',
                      desc: isArabic
                          ? 'نصمم تجربة سلسة وعصرية عبر التطبيق والموقع وسهولة الطلب والتواصل.'
                          : 'Delivering modern convenience across digital platforms and branches.',
                      icon: Icons.auto_awesome,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ValueItem extends StatelessWidget {
  final String title;
  final String desc;
  final IconData icon;

  const _ValueItem({
    required this.title,
    required this.desc,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: FlybyColors.burgundy.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: FlybyColors.burgundy, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 4),
                Text(
                  desc,
                  style: const TextStyle(fontSize: 14, color: FlybyColors.textSecondary, height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
