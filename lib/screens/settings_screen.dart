import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../core/app_theme.dart';
import '../widgets/islamic_star_badge.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('الإعدادات والتفضيلات'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
            AppTheme.pagePadding, 16, AppTheme.pagePadding, 90),
        children: [
          // Notifications Section
          Card(
            child: SwitchListTile(
              secondary: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.teal.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.notifications_active_rounded,
                    color: Colors.teal),
              ),
              title: const Text('التنبيهات اليومية'),
              subtitle: const Text('تلقي دعاء عشوائي كل يوم للتذكرة'),
              value: provider.notificationsEnabled,
              onChanged: (val) {
                provider.toggleNotifications(val);
              },
            ),
          ),
          const SizedBox(height: 12),

          // Font Size Section
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Theme.of(context)
                              .colorScheme
                              .primary
                              .withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(Icons.format_size_rounded,
                            color: Theme.of(context).colorScheme.primary),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        'حجم خط الأدعية',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('صغير (14)'),
                      Expanded(
                        child: Slider(
                          value: provider.fontSize,
                          min: 14.0,
                          max: 28.0,
                          divisions: 7,
                          label: provider.fontSize.round().toString(),
                          onChanged: (val) {
                            provider.updateFontSize(val);
                          },
                        ),
                      ),
                      const Text('كبير (28)'),
                    ],
                  ),
                  Center(
                    child: Text(
                      '« رَبَّنَا آتِنَا فِي الدُّنْيَا حَسَنَةً »',
                      style: TextStyle(
                        fontSize: provider.fontSize,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),

          // About App Card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const IslamicStarBadge(size: 60),
                  const SizedBox(height: 12),
                  const Text(
                    'أدعية الأنبياء والمرسلين',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'الإصدار 1.0.0',
                    style: TextStyle(color: Colors.grey, fontSize: 13),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'تطبيق إسلامي شامل يعمل بدون إنترنت لتدبر وحفظ أدعية الأنبياء الواردة في القرآن الكريم.',
                    style: TextStyle(
                      color: Theme.of(context)
                          .colorScheme
                          .onSurface
                          .withValues(alpha: 0.7),
                      fontSize: 13,
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
