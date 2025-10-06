import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:widgets_app/config/menu/menu_items.dart';

class HomeScreen extends StatelessWidget {
  static const name = 'home_screen';
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter + Material 3')),
      body: _HomeView(),
    );
  }
}

class _HomeView extends StatelessWidget {
  const _HomeView();

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;

    return ListView.builder(
      itemCount: appMenuItems.length,
      itemBuilder: (context, i) {
        final item = appMenuItems[i];

        return ListTile(
          title: Text(item.title),
          subtitle: Text(item.subtitle),
          leading: Icon(item.icon, color: color.primary),
          trailing: Icon(Icons.arrow_forward_ios_rounded, color: color.primary),
          onTap: () {
            // print(item.link);
            // Navigator.pushNamed(context, item.link);

            // context.push(item.link);

            context.push(item.link);
          },
        );
      },
    );
  }
}
