import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class ContactsScreen extends StatelessWidget {
  const ContactsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Emergency Contacts'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24.0),
        children: [
          _buildContactCard(context, 'Mom', '+1 555-0100', true),
          _buildContactCard(context, 'John Doe', '+1 555-0101', false),
          _buildContactCard(context, 'Office Security', '+1 555-0200', false),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        icon: const Icon(LucideIcons.plus),
        label: const Text('Add Contact'),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
    );
  }

  Widget _buildContactCard(BuildContext context, String name, String phone, bool isPriority) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      color: Theme.of(context).colorScheme.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: CircleAvatar(
          backgroundColor: isPriority ? Theme.of(context).colorScheme.error : Colors.white10,
          child: Icon(LucideIcons.user, color: isPriority ? Colors.white : Colors.white70),
        ),
        title: Row(
          children: [
            Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
            if (isPriority) ...[
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.error.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  'PRIORITY',
                  style: TextStyle(
                    fontSize: 10,
                    color: Theme.of(context).colorScheme.error,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ]
          ],
        ),
        subtitle: Text(phone),
        trailing: IconButton(
          icon: const Icon(LucideIcons.trash2, color: Colors.white30),
          onPressed: () {},
        ),
      ),
    );
  }
}
