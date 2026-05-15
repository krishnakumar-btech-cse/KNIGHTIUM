import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';

class AiAssistantScreen extends StatelessWidget {
  const AiAssistantScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Emergency Triage'),
        automaticallyImplyLeading: false,
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Opacity(
              opacity: 0.15,
              child: Image.asset(
                'assets/images/knight_bg.png',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => const SizedBox(),
              ),
            ),
          ),
          SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 20),
              Text(
                'I\'m here.\nWhat happened?',
                style: Theme.of(context).textTheme.displayMedium,
              ),
              const SizedBox(height: 40),
              
              // Voice Input Mockup
              Container(
                padding: const EdgeInsets.symmetric(vertical: 24),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Theme.of(context).colorScheme.primary.withOpacity(0.3)),
                ),
                child: Column(
                  children: [
                    Icon(LucideIcons.mic, size: 48, color: Theme.of(context).colorScheme.primary),
                    const SizedBox(height: 12),
                    Text('Tap to speak', style: Theme.of(context).textTheme.bodyLarge),
                  ],
                ),
              ),
              const SizedBox(height: 40),
              
              Text('Quick Options', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 16),
              
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  _buildQuickButton(context, 'Accident', LucideIcons.car),
                  _buildQuickButton(context, 'Injury', LucideIcons.activity),
                  _buildQuickButton(context, 'Fire', LucideIcons.flame),
                  _buildQuickButton(context, 'Theft', LucideIcons.shieldAlert),
                  _buildQuickButton(context, 'Other', LucideIcons.moreHorizontal),
                ],
              ),
              
              const Spacer(),
              TextField(
                decoration: InputDecoration(
                  hintText: 'Type what happened...',
                  suffixIcon: IconButton(
                    icon: const Icon(LucideIcons.send),
                    onPressed: () => context.go('/emergency-status'),
                  ),
                ),
                onSubmitted: (_) => context.go('/emergency-status'),
              ),
            ],
          ),
        ),
      ),
      ],
      ),
    );
  }

  Widget _buildQuickButton(BuildContext context, String label, IconData icon) {
    return ActionChip(
      avatar: Icon(icon, size: 18, color: Colors.white),
      label: Text(label),
      backgroundColor: Colors.white10,
      padding: const EdgeInsets.all(12),
      onPressed: () {
        context.go('/emergency-status');
      },
    );
  }
}
