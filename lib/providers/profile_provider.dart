import 'package:flutter_riverpod/flutter_riverpod.dart';

class UserProfile {
final String name;
final String email;

const UserProfile({
required this.name,
required this.email,
});
}

final profileProvider = Provider<UserProfile>((ref) {
return const UserProfile(
name: 'Utilisateur Test',
email: '[utilisateur@test.com](mailto:utilisateur@test.com)',
);
});
