import 'package:fake_medicine_detection_app/core/constants/app_constants.dart';
import 'package:fake_medicine_detection_app/core/theme/app_theme.dart';
import 'package:fake_medicine_detection_app/features/auth/screens/guest_entry_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// LanguageSelectionScreen lets the user choose between English and Urdu.
/// Urdu uses right-to-left (RTL) layout. This is an MVP requirement.
class LanguageSelectionScreen extends ConsumerStatefulWidget {
  const LanguageSelectionScreen({super.key});

  @override
  ConsumerState<LanguageSelectionScreen> createState() => _LanguageSelectionScreenState();
}

class _LanguageSelectionScreenState extends ConsumerState<LanguageSelectionScreen> {
  Locale? _selectedLocale;

  @override
  void initState() {
    super.initState();
    _loadSavedLanguage();
  }

  Future<void> _loadSavedLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    final langCode = prefs.getString(AppConstants.keyLanguage);
    if (langCode != null) {
      setState(() {
        _selectedLocale = langCode == 'ur' ? const Locale('ur', 'PK') : const Locale('en', 'US');
      });
    }
  }

  Future<void> _saveLanguage(Locale locale) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(AppConstants.keyLanguage, locale.languageCode);
  }

  void _selectLanguage(Locale locale) {
    setState(() {
      _selectedLocale = locale;
    });
    _saveLanguage(locale);
  }

  void _continueToApp() {
    if (_selectedLocale == null) {
      // Default to English if nothing selected
      _selectLanguage(const Locale('en', 'US'));
    }
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => const GuestEntryScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isUrdu = _selectedLocale?.languageCode == 'ur';

    return Directionality(
      textDirection: isUrdu ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: AppTheme.backgroundColor,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppConstants.paddingLarge),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Spacer(),
                Container(
                  width: 100,
                  height: 100,
                  decoration: const BoxDecoration(
                    color: AppTheme.primaryColor,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.medication,
                    size: 50,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 32),
                Text(
                  isUrdu ? 'زبان منتخب کریں' : 'Select Language',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textPrimary,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                Text(
                  isUrdu
                      ? 'براہِ کرم اپنی زبان منتخب کریں:'
                      : 'Please choose your preferred language:',
                  style: const TextStyle(
                    fontSize: 16,
                    color: AppTheme.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),
                // English option
                _buildLanguageOption(
                  icon: Icons.language,
                  title: 'English',
                  subtitle: 'English (US)',
                  locale: const Locale('en', 'US'),
                  isSelected: _selectedLocale?.languageCode == 'en',
                ),
                const SizedBox(height: 16),
                // Urdu option
                _buildLanguageOption(
                  icon: Icons.language,
                  title: 'اردو',
                  subtitle: 'Urdu (PK)',
                  locale: const Locale('ur', 'PK'),
                  isSelected: _selectedLocale?.languageCode == 'ur',
                ),
                const Spacer(),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: _continueToApp,
                  child: Text(isUrdu ? 'آگے بڑھیں' : 'Continue'),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLanguageOption({
    required IconData icon,
    required String title,
    required String subtitle,
    required Locale locale,
    required bool isSelected,
  }) {
    return Material(
      color: AppTheme.surfaceColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: isSelected ? AppTheme.primaryColor : AppTheme.dividerColor,
          width: isSelected ? 2 : 1,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        leading: Icon(icon, color: AppTheme.primaryColor),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: isSelected ? AppTheme.primaryColor : AppTheme.textPrimary,
          ),
        ),
        subtitle: Text(subtitle, style: const TextStyle(color: AppTheme.textSecondary)),
        trailing: isSelected
            ? const Icon(Icons.check_circle, color: AppTheme.primaryColor)
            : null,
        onTap: () => _selectLanguage(locale),
      ),
    );
  }
}