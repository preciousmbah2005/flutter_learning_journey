import 'package:material_ui/material_ui.dart';

const profiles = [
  Profile('Mbah Precious Inyee', 'Student, Yaoundé', '+237 6  97 49 95 86'),
  Profile('Dr. Fotsing', 'Researcher, Yaoundé', '+237 6 00 00 00 02'),
  Profile('Luscher lema', 'Student, Yaoundé', '+237 6 00 00 00 03'),
];

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
      ),
      home: Scaffold(
        appBar: AppBar(title: const Text('Profiles')),
        body: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: profiles.length,
          itemBuilder: (context, index) {
            final p = profiles[index];
            return ProfileCard(name: p.name, role: p.role, phone: p.phone);
          },
        ),
      ),
    );
  }
}

class Profile {
  const Profile(this.name, this.role, this.phone);

  final String name;
  final String role;
  final String phone;
}

class ProfileCard extends StatelessWidget {
  const ProfileCard({
    super.key,
    required this.name,
    required this.role,
    required this.phone,
  });

  final String name;
  final String role;
  final String phone;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            const CircleAvatar(radius: 32, child: Icon(Icons.person, size: 32)),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: textTheme.titleLarge),
                  Text(role),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.phone, size: 16),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text('This is a very very very very very very very very long text that will not fit on one line of the screen',
                      overflow: TextOverflow.ellipsis,
                      ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}