import 'package:flutter/material.dart';
import '../res/colors.dart';

/// This file demonstrates how to use the new AppColors system throughout the project.
/// Replace all hardcoded Colors.* with AppColors.* for consistency.

class ColorUsageExamples extends StatelessWidget {
  const ColorUsageExamples({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: Text(
          'Color Usage Examples',
          style: TextStyle(
            color: AppColors.text,
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: AppColors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: AppColors.text),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildColorSection('Primary Colors', [
              AppColors.primary,
              AppColors.primaryDark,
              AppColors.primaryLight,
            ]),

            _buildColorSection('Status Colors', [
              AppColors.success,
              AppColors.warning,
              AppColors.danger,
              AppColors.info,
            ]),

            _buildColorSection('Text Colors', [
              AppColors.text,
              AppColors.textSecondary,
              AppColors.subtext,
              AppColors.textLight,
            ]),

            _buildColorSection('Background Colors', [
              AppColors.bg,
              AppColors.bgSecondary,
              AppColors.bgTertiary,
            ]),

            _buildColorSection('Card & Surface Colors', [
              AppColors.card,
              AppColors.cardSecondary,
              AppColors.surface,
            ]),

            _buildColorSection('Border Colors', [
              AppColors.border,
              AppColors.borderLight,
            ]),

            _buildColorSection('Interactive Colors', [
              AppColors.hover,
              AppColors.pressed,
              AppColors.focus,
            ]),

            const SizedBox(height: 32),

            // Example buttons using the color system
            _buildExampleButtons(),

            const SizedBox(height: 32),

            // Example cards using the color system
            _buildExampleCards(),
          ],
        ),
      ),
    );
  }

  Widget _buildColorSection(String title, List<Color> colors) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            color: AppColors.text,
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: colors.map((color) => _buildColorChip(color)).toList(),
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  Widget _buildColorChip(Color color) {
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowLight,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Center(
        child: Text(
          '#${color.value.toRadixString(16).substring(2).toUpperCase()}',
          style: TextStyle(
            color: _getContrastColor(color),
            fontSize: 10,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Color _getContrastColor(Color color) {
    // Simple contrast calculation
    final luminance = color.computeLuminance();
    return luminance > 0.5 ? AppColors.black : AppColors.white;
  }

  Widget _buildExampleButtons() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Example Buttons',
          style: TextStyle(
            color: AppColors.text,
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('Primary Button'),
            ),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.success,
                foregroundColor: AppColors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('Success Button'),
            ),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.danger,
                foregroundColor: AppColors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('Danger Button'),
            ),
            OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primary,
                side: BorderSide(color: AppColors.primary),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('Outlined Button'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildExampleCards() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Example Cards',
          style: TextStyle(
            color: AppColors.text,
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 16,
          runSpacing: 16,
          children: [
            _buildExampleCard(
              title: 'Info Card',
              subtitle: 'This is an information card',
              icon: Icons.info,
              color: AppColors.info,
            ),
            _buildExampleCard(
              title: 'Success Card',
              subtitle: 'This is a success card',
              icon: Icons.check_circle,
              color: AppColors.success,
            ),
            _buildExampleCard(
              title: 'Warning Card',
              subtitle: 'This is a warning card',
              icon: Icons.warning,
              color: AppColors.warning,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildExampleCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      width: 200,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderLight),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowLight,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  icon,
                  color: color,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    color: AppColors.text,
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            subtitle,
            style: TextStyle(
              color: AppColors.subtext,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}

/// Usage Examples:
/// 
/// 1. Replace Colors.blue with AppColors.primary
/// 2. Replace Colors.red with AppColors.danger
/// 3. Replace Colors.green with AppColors.success
/// 4. Replace Colors.orange with AppColors.warning
/// 5. Replace Colors.grey with AppColors.subtext or AppColors.bgSecondary
/// 6. Replace Colors.white with AppColors.white
/// 7. Replace Colors.black with AppColors.text or AppColors.black
/// 
/// Example:
/// Before: backgroundColor: Colors.blue
/// After: backgroundColor: AppColors.primary
/// 
/// Before: color: Colors.grey[600]
/// After: color: AppColors.subtext
/// 
/// Before: border: Border.all(color: Colors.grey.shade300)
/// After: border: Border.all(color: AppColors.border)
