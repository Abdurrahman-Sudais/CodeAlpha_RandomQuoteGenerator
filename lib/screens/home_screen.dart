import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/quote.dart';
import '../services/quote_service.dart';
import '../theme/theme_controller.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  final QuoteService _service = QuoteService();

  Quote? _quote;
  bool _loading = true;
  bool _error = false;

  // Key changes on every new quote so AnimatedSwitcher knows to re-animate.
  int _quoteKey = 0;

  // Pulsing animation on the "New Quote" button while loading.
  late final AnimationController _loadingPulse;

  @override
  void initState() {
    super.initState();
    _loadingPulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    )..repeat(reverse: true);
    _fetchQuote();
  }

  @override
  void dispose() {
    _loadingPulse.dispose();
    super.dispose();
  }

  Future<void> _fetchQuote() async {
    setState(() {
      _loading = true;
      _error = false;
    });

    final result = await _service.fetchRandomQuote();

    if (!mounted) return;
    setState(() {
      _quote = result;
      _loading = false;
      _quoteKey++;
    });
  }

  void _copyToClipboard() {
    if (_quote == null) return;
    Clipboard.setData(
      ClipboardData(text: '"${_quote!.text}" — ${_quote!.author}'),
    );
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Quote copied to clipboard'),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  IconData get _themeIcon {
    return switch (ThemeController.instance.themeMode) {
      ThemeMode.light => Icons.light_mode,
      ThemeMode.dark => Icons.dark_mode,
      _ => Icons.brightness_auto,
    };
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daily Quotes'),
        actions: [
          PopupMenuButton<ThemeMode>(
            icon: Icon(_themeIcon),
            tooltip: 'Theme',
            onSelected: (mode) {
              ThemeController.instance.setThemeMode(mode);
              setState(() {});
            },
            itemBuilder: (_) => [
              _themeOption(ThemeMode.system, 'System', Icons.brightness_auto),
              _themeOption(ThemeMode.light, 'Light', Icons.light_mode),
              _themeOption(ThemeMode.dark, 'Dark', Icons.dark_mode),
            ],
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28.0, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: _buildQuoteCard(cs, textTheme)),
              const SizedBox(height: 24),
              _buildActions(cs),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuoteCard(ColorScheme cs, TextTheme textTheme) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 480),
      switchInCurve: Curves.easeOutCubic,
      switchOutCurve: Curves.easeInCubic,
      transitionBuilder: (child, animation) {
        return FadeTransition(
          opacity: animation,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.06),
              end: Offset.zero,
            ).animate(animation),
            child: child,
          ),
        );
      },
      child: _loading
          ? _buildLoadingCard(cs, key: const ValueKey('loading'))
          : _buildContentCard(cs, textTheme, key: ValueKey(_quoteKey)),
    );
  }

  Widget _buildContentCard(
    ColorScheme cs,
    TextTheme textTheme, {
    required Key key,
  }) {
    final quote = _quote;
    if (quote == null) return const SizedBox(key: ValueKey('empty'));

    return Container(
      key: key,
      decoration: BoxDecoration(
        color: cs.primaryContainer,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: cs.primary.withOpacity(0.12),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.format_quote_rounded, size: 40, color: cs.primary),
          const SizedBox(height: 20),
          Text(
            quote.text,
            style: textTheme.titleLarge?.copyWith(
              color: cs.onPrimaryContainer,
              fontWeight: FontWeight.w500,
              height: 1.55,
            ),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Container(
                width: 32,
                height: 2,
                decoration: BoxDecoration(
                  color: cs.primary,
                  borderRadius: BorderRadius.circular(1),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  quote.author,
                  style: textTheme.bodyMedium?.copyWith(
                    color: cs.onPrimaryContainer.withOpacity(0.75),
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.4,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingCard(ColorScheme cs, {required Key key}) {
    return Container(
      key: key,
      decoration: BoxDecoration(
        color: cs.primaryContainer.withOpacity(0.5),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Center(
        child: CircularProgressIndicator(color: cs.primary),
      ),
    );
  }

  Widget _buildActions(ColorScheme cs) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FilledButton.icon(
          onPressed: _loading ? null : _fetchQuote,
          icon: _loading
              ? SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: cs.onPrimary,
                  ),
                )
              : const Icon(Icons.refresh_rounded),
          label: Text(_loading ? 'Fetching quote...' : 'New Quote'),
          style: FilledButton.styleFrom(
            minimumSize: const Size(double.infinity, 52),
            textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: _loading ? null : _copyToClipboard,
          icon: const Icon(Icons.copy_rounded),
          label: const Text('Copy Quote'),
          style: OutlinedButton.styleFrom(
            minimumSize: const Size(double.infinity, 48),
          ),
        ),
      ],
    );
  }

  PopupMenuItem<ThemeMode> _themeOption(
    ThemeMode mode,
    String label,
    IconData icon,
  ) {
    final isSelected = ThemeController.instance.themeMode == mode;
    return PopupMenuItem(
      value: mode,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 20),
          const SizedBox(width: 12),
          Text(label),
          if (isSelected) ...[
            const SizedBox(width: 16),
            const Icon(Icons.check, size: 18),
          ],
        ],
      ),
    );
  }
}
