import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        body: ListView(
          children: [
            ListTile(
              title: const Text('Cubits'),
              trailing: const Icon(Icons.arrow_forward_ios),
              subtitle: const Text('Cubits Counter'),
              onTap: () {
                context.push('/cubits');
              },
            ),
            ListTile(
              title: const Text('BLoC'),
              trailing: const Icon(Icons.arrow_forward_ios),
              subtitle: const Text('BLoC Counter'),
              onTap: () {
                context.push('/bloc');
              },
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.0),
              child: Divider(),
            ),
            ListTile(
              title: const Text('Register'),
              trailing: const Icon(Icons.arrow_forward_ios),
              subtitle: const Text('Register'),
              onTap: () {
                context.push('/register');
              },
            ),
          ],
        ),
      );
}
