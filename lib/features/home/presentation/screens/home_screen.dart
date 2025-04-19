import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          ListTile(
            title: Text('Cubits'),
            trailing: Icon(Icons.arrow_forward_ios),
            subtitle: Text('Cubits Counter'),
            onTap: () {
              context.push('/cubits');
            },
          ),
          ListTile(
            title: Text('Bloc'),
            trailing: Icon(Icons.arrow_forward_ios),
            subtitle: Text('Bloc Counter'),
            onTap: () {
              context.push('/bloc');
            },
          ),
        ],
      ),
    );
  }
}
