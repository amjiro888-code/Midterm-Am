import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  void _navigateTo(BuildContext context, String routeName) {
    Navigator.of(context).pop();
    Navigator.of(context).pushReplacementNamed(routeName);
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          UserAccountsDrawerHeader(accountName: Text("Amji"), accountEmail: Text("Amjiro@gmail.com"),
            decoration: BoxDecoration(color: const Color.fromARGB(255, 114, 114, 116)),
            currentAccountPictureSize: Size(88, 55),
              currentAccountPicture: CircleAvatar(
              backgroundImage: AssetImage('assets/am.png'),
            ),
            ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('ໜ້າ Home'),
            onTap: () => _navigateTo(context, '/'),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.shopping_bag),
            title: const Text('ໜ້າ Product'),
            onTap: () => _navigateTo(context, '/product'),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text('ໜ້າ Developer'),
            onTap: () => _navigateTo(context, '/developer'),
          ),
        ],
      ),
    );
  }
}