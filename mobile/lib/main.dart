import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await _signInAnonymously();
  runApp(const ShayariApp());
}

Future<void> _signInAnonymously() async {
  if (FirebaseAuth.instance.currentUser == null) {
    await FirebaseAuth.instance.signInAnonymously();
  }
}

class ShayariApp extends StatelessWidget {
  const ShayariApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Shiyari',
      theme: ThemeData(colorSchemeSeed: Colors.purple, useMaterial3: true),
      home: const ShayariHomePage(),
    );
  }
}

class ShayariHomePage extends StatefulWidget {
  const ShayariHomePage({super.key});

  @override
  State<ShayariHomePage> createState() => _ShayariHomePageState();
}

class _ShayariHomePageState extends State<ShayariHomePage> {
  final _searchCtrl = TextEditingController();

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Shiyari'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(56),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: _searchCtrl,
              onChanged: (_) => setState(() {}),
              decoration: const InputDecoration(
                hintText: 'Search shayari...',
                prefixIcon: Icon(Icons.search),
              ),
            ),
          ),
        ),
      ),
      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: FirebaseFirestore.instance
            .collection('shayari')
            .orderBy('createdAt', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final docs = snapshot.data?.docs ?? [];
          final query = _searchCtrl.text.trim().toLowerCase();
          final filtered = docs.where((d) {
            final data = d.data();
            final title = (data['title'] ?? '').toString().toLowerCase();
            final body = (data['body'] ?? '').toString().toLowerCase();
            return query.isEmpty || title.contains(query) || body.contains(query);
          }).toList();

          if (filtered.isEmpty) {
            return const Center(child: Text('No shayari found.'));
          }

          return ListView.builder(
            itemCount: filtered.length,
            itemBuilder: (context, index) {
              final doc = filtered[index];
              final data = doc.data();
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: ListTile(
                  title: Text((data['title'] ?? '').toString()),
                  subtitle: Text((data['body'] ?? '').toString()),
                  trailing: FavoriteButton(shayariId: doc.id),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class FavoriteButton extends StatelessWidget {
  const FavoriteButton({super.key, required this.shayariId});

  final String shayariId;

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return const SizedBox.shrink();

    final ref = FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .collection('favorites')
        .doc(shayariId);

    return StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
      stream: ref.snapshots(),
      builder: (context, snapshot) {
        final isFav = snapshot.data?.exists ?? false;

        return IconButton(
          icon: Icon(isFav ? Icons.favorite : Icons.favorite_border),
          color: isFav ? Colors.red : null,
          onPressed: () async {
            if (isFav) {
              await ref.delete();
            } else {
              await ref.set({
                'shayariId': shayariId,
                'savedAt': FieldValue.serverTimestamp(),
              });
            }
          },
        );
      },
    );
  }
}
