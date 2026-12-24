import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import '../models/supplication.dart';
import '../providers/app_provider.dart';
import '../core/app_theme.dart';

class SupplicationDetailScreen extends StatelessWidget {
  final Supplication supplication;

  const SupplicationDetailScreen({super.key, required this.supplication});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final currentSupp = provider.supplications
        .firstWhere((s) => s.id == supplication.id, orElse: () => supplication);

    return Scaffold(
      appBar: AppBar(
        title: Text(currentSupp.prophetName),
        actions: [
          IconButton(
            icon: Icon(
              currentSupp.isFavorite
                  ? Icons.favorite_rounded
                  : Icons.favorite_border_rounded,
              color: currentSupp.isFavorite ? Colors.red : Colors.white,
            ),
            onPressed: () {
              provider.toggleFavorite(currentSupp.id);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    currentSupp.isFavorite
                        ? 'تمت الإزالة من المفضلة'
                        : 'تمت الإضافة إلى المفضلة',
                  ),
                  duration: const Duration(seconds: 1),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.share_rounded),
            onPressed: () {
              Share.share(
                  'دعاء ${currentSupp.prophetName}:\n\n« ${currentSupp.text} »\n\nالمصدر: ${currentSupp.source}');
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppTheme.pagePadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Supplication Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Chip(
                          label: Text(currentSupp.source),
                          backgroundColor: Theme.of(context)
                              .colorScheme
                              .secondary
                              .withValues(alpha: 0.1),
                          labelStyle: TextStyle(
                            color: Theme.of(context).colorScheme.secondary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.copy_rounded, color: Colors.grey),
                          onPressed: () {
                            Clipboard.setData(
                                ClipboardData(text: currentSupp.text));
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('تم نسخ النص إلى الحافظة'),
                                duration: Duration(seconds: 1),
                              ),
                            );
                          },
                          tooltip: 'نسخ الدعاء',
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Text(
                      '« ${currentSupp.text} »',
                      style: TextStyle(
                        fontSize: provider.fontSize,
                        height: 1.8,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 30),
                    const Divider(),
                    const SizedBox(height: 16),
                    const Text(
                      'التفسير والتدبر',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      currentSupp.explanation,
                      style: TextStyle(
                        fontSize: 15,
                        height: 1.6,
                        color: Theme.of(context)
                            .colorScheme
                            .onSurface
                            .withValues(alpha: 0.8),
                      ),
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
