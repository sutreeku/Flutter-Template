import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class EditProfilePage extends ConsumerWidget {
  const EditProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Profile')),

      resizeToAvoidBottomInset: true,
      backgroundColor: const Color(0xFFF4F7F7),

      body: const Text('edit profile'),
    );
  }
}
