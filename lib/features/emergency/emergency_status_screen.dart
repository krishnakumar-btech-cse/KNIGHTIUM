import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';

class EmergencyStatusScreen extends StatefulWidget {
  const EmergencyStatusScreen({super.key});

  @override
  State<EmergencyStatusScreen> createState() => _EmergencyStatusScreenState();
}

class _EmergencyStatusScreenState extends State<EmergencyStatusScreen> {
  String _status = 'Contacting emergency services...';
  double _progress = 0.2;
  bool _isEscalating = false;

  @override
  void initState() {
    super.initState();
    // Simulate finding service -> escalating if no response
    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
      setState(() {
        _progress = 0.5;
        _status = 'Waiting for response from JIPMER Hospital...';
      });
      
      Future.delayed(const Duration(seconds: 4), () {
        if (!mounted) return;
        setState(() {
          _isEscalating = true;
          _progress = 0.6;
          _status = 'Trying alternate emergency services...';
        });
        
        Future.delayed(const Duration(seconds: 3), () {
          if (!mounted) return;
          context.go('/confirmation');
        });
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.warning_amber_rounded, color: Colors.redAccent),
            const SizedBox(width: 8),
            Text(
              'Emergency in Progress',
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ],
        ),
        automaticallyImplyLeading: false,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    Icon(
                      _isEscalating ? LucideIcons.refreshCw : LucideIcons.radio,
                      size: 64,
                      color: _isEscalating ? Theme.of(context).colorScheme.secondary : Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(height: 24),
                    Text(
                      _status,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 32),
                    LinearProgressIndicator(
                      value: _progress,
                      backgroundColor: Colors.white10,
                      color: _isEscalating ? Theme.of(context).colorScheme.secondary : Theme.of(context).colorScheme.primary,
                      minHeight: 8,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),
              if (!_isEscalating) ...[
                ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Colors.white10,
                    child: Icon(LucideIcons.building, color: Colors.white),
                  ),
                  title: const Text('JIPMER Hospital'),
                  subtitle: const Text('2.5 km away'),
                  trailing: IconButton(
                    icon: const Icon(LucideIcons.phone),
                    onPressed: () {},
                  ),
                ),
              ] else ...[
                const ListTile(
                  leading: CircularProgressIndicator(),
                  title: Text('Locating nearest available unit...'),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
