import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

void main() => runApp(const L5App());

class L5App extends StatelessWidget {
  const L5App({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab5 v2',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const HubScreen(),
    );
  }
}

class HubScreen extends StatelessWidget {
  const HubScreen({super.key});

  void popSnack(BuildContext c, String t) {
    ScaffoldMessenger.of(c).showSnackBar(SnackBar(content: Text(t)));
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Hub'),
          bottom: const TabBar(tabs: [Tab(text: 'List'), Tab(text: 'Grid')]),
        ),
        drawer: Drawer(
          child: ListView(
            children: [
              const DrawerHeader(
                decoration: BoxDecoration(color: Colors.indigo),
                child: Text('Menu', style: TextStyle(color: Colors.white)),
              ),
              ListTile(title: const Text('Home'), onTap: () => popSnack(context, 'Home')),
              ListTile(title: const Text('Profile'), onTap: () => popSnack(context, 'Profile')),
              ListTile(title: const Text('Settings'), onTap: () => popSnack(context, 'Settings')),
              ListTile(title: const Text('Logout'), onTap: () => popSnack(context, 'Logout')),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _FiveListTab(),
            _ImageGridTab(),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () => Fluttertoast.showToast(msg: 'Hello, Flutter!'),
          child: const Icon(Icons.campaign),
        ),
        bottomNavigationBar: BottomAppBar(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              IconButton(
                tooltip: '10 Items',
                icon: const Icon(Icons.format_list_bulleted),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const TenListScreen()),
                ),
              ),
              IconButton(
                tooltip: 'Colored Grid',
                icon: const Icon(Icons.grid_on),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SixColorGridScreen()),
                ),
              ),
              IconButton(
                tooltip: 'Cards',
                icon: const Icon(Icons.credit_card),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const CardsViewScreen()),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FiveListTab extends StatelessWidget {
  const _FiveListTab();
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 5,
      itemBuilder: (_, i) => ListTile(
        leading: const Icon(Icons.star_border),
        title: Text('Item ${i + 1}'),
      ),
    );
  }
}

class _ImageGridTab extends StatelessWidget {
  const _ImageGridTab();
  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 3,
      children: List.generate(6, (i) {
        final u = 'https://picsum.photos/seed/l5_$i/200';
        return Padding(
          padding: const EdgeInsets.all(8),
          child: Image.network(u, fit: BoxFit.cover),
        );
      }),
    );
  }
}

class TenListScreen extends StatelessWidget {
  const TenListScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('10 Items')),
      body: ListView.builder(
        itemCount: 10,
        itemBuilder: (_, i) => ListTile(
          leading: const Icon(Icons.label_outline),
          title: Text('Title ${i + 1}'),
          subtitle: Text('Subtitle ${i + 1}'),
        ),
      ),
    );
  }
}

class SixColorGridScreen extends StatelessWidget {
  const SixColorGridScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final cs = Colors.primaries.take(6).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Colored Grid')),
      body: GridView.count(
        crossAxisCount: 3,
        children: List.generate(6, (i) {
          return Container(
            margin: const EdgeInsets.all(8),
            color: cs[i % cs.length],
            child: Center(
              child: Text('${i + 1}', style: const TextStyle(fontSize: 22, color: Colors.white)),
            ),
          );
        }),
      ),
    );
  }
}

class CardsViewScreen extends StatelessWidget {
  const CardsViewScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final data = [
      ('https://picsum.photos/300?l=1', 'Header 1', 'Small description 1'),
      ('https://picsum.photos/300?l=2', 'Header 2', 'Small description 2'),
      ('https://picsum.photos/300?l=3', 'Header 3', 'Small description 3'),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Cards')),
      body: ListView(
        children: data
            .map((e) => Card(
                  margin: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.network(e.$1, height: 160, width: double.infinity, fit: BoxFit.cover),
                      ListTile(title: Text(e.$2), subtitle: Text(e.$3)),
                    ],
                  ),
                ))
            .toList(),
      ),
    );
  }
}
