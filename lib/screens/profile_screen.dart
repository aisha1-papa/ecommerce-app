import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/profile_provider.dart';

class ProfileScreen extends ConsumerWidget {
const ProfileScreen({super.key});

@override
Widget build(BuildContext context, WidgetRef ref) {
final profile = ref.watch(profileProvider);

return Scaffold(
  appBar: AppBar(
    title: const Text('Mon profil'),
  ),
  body: Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircleAvatar(
            radius: 50,
            child: Icon(
              Icons.person,
              size: 55,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            profile.name,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Text(
            profile.email,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ],
      ),
    ),
  ),
);


}
}
